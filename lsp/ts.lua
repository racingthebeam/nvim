return {
  cmd = { 'typescript-language-server', '--stdio' },
  filetypes = { 'typescript', 'typescript.tsx', 'typescriptreact', 'javascript' },
  root_markers = { '.git', 'tsconfig.json' },
  settings = {},
  init_options = { hostInfo = 'neovim' },
  single_file_support = true,
}
