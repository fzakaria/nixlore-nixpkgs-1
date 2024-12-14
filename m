From: "Nindouja" <Nindouja@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jetbrains.plugins: add several plugins
Date: Sat, 14 Dec 2024 15:24:12 +0000
Message-ID: <352979.c2543153006@nixpkgs.nixlore.dev>
In-Reply-To: <352979@nixpkgs.nixlore.dev>
References: <352979@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352979#issuecomment-2543153006
X-GitHub-Login: Nindouja
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the review @leona-ya. The rebase was kinda messy so I prefered starting fresh from master. As all my changes were made via the update_plugin script is way less work, and should be much more cleaner.

I've added also added a few plugins, here is the full list:

- https://plugins.jetbrains.com/plugin/8607-nixidea
- https://plugins.jetbrains.com/plugin/17718-github-copilot
- https://plugins.jetbrains.com/plugin/7793-markdown
- https://plugins.jetbrains.com/plugin/20146-mermaid
- https://plugins.jetbrains.com/plugin/10037-csv-editor
- https://plugins.jetbrains.com/plugin/25594-nix-lsp
- https://plugins.jetbrains.com/plugin/12024-cognitivecomplexity
- https://plugins.jetbrains.com/plugin/2162-string-manipulation
- https://plugins.jetbrains.com/plugin/23043-mermaid-chart
- https://plugins.jetbrains.com/plugin/21667-code-complexity
- https://plugins.jetbrains.com/plugin/7125-grep-console
- https://plugins.jetbrains.com/plugin/9792-key-promoter-x
- https://plugins.jetbrains.com/plugin/10080-rainbow-brackets
- https://plugins.jetbrains.com/plugin/12896-rainbow-csv
- https://plugins.jetbrains.com/plugin/9836-randomness
- https://plugins.jetbrains.com/plugin/7499-gittoolbox
- https://plugins.jetbrains.com/plugin/7425-wakatime
- https://plugins.jetbrains.com/plugin/23927-extra-ide-tweaks
- https://plugins.jetbrains.com/plugin/16604-extra-toolwindow-colorful-icons
- https://plugins.jetbrains.com/plugin/11058-extra-icons
- https://plugins.jetbrains.com/plugin/24559-extra-tools-pack
- https://plugins.jetbrains.com/plugin/14708-mario-progress-bar
- https://plugins.jetbrains.com/plugin/21551-ferris
- https://plugins.jetbrains.com/plugin/6884-handlebars-mustache
- https://plugins.jetbrains.com/plugin/7177-file-watchers
- https://plugins.jetbrains.com/plugin/7275-codeglance
- https://plugins.jetbrains.com/plugin/13308-indent-rainbow
- https://plugins.jetbrains.com/plugin/18824-codeglance-pro
- https://plugins.jetbrains.com/plugin/22857-gitlab
- https://plugins.jetbrains.com/plugin/8195-toml
- https://plugins.jetbrains.com/plugin/21962-dev-containers
- https://plugins.jetbrains.com/plugin/4230-bashsupport
- https://plugins.jetbrains.com/plugin/9525--env-files-support
- https://plugins.jetbrains.com/plugin/18922-gerry-themes
- https://plugins.jetbrains.com/plugin/26084-markdtask
- https://plugins.jetbrains.com/plugin/164-ideavim
- https://plugins.jetbrains.com/plugin/21904-developer-tools
- https://plugins.jetbrains.com/plugin/14823-full-line-code-completion
