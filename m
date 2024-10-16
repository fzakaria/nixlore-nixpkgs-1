From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] pnpm: 9.12.1 -> 9.12.2
Date: Wed, 16 Oct 2024 19:40:37 +0000
Message-ID: <349093.c2417783235@nixpkgs.nixlore.dev>
In-Reply-To: <349093@nixpkgs.nixlore.dev>
References: <349093@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349093#issuecomment-2417783235
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Most packages fail with ` ERR_PNPM_NO_OFFLINE_TARBALL  A package is missing from the store but cannot download it in offline mode. The missing package may be downloaded from https://registry.npmjs.org/xxx/-/xxx.tgz.`
I'll investigate this on the weekend when I'll have time.

Result of `nixpkgs-review pr 349093` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  42 packages failed to build:

- astro-language-server
- authelia
- autoprefixer
- cdxgen
- clash-verge-rev
- en-croissant
- follow
- gitbutler
- goofcord
- heroic
- heroic-unwrapped
- homebox
- legcord
- lemmy-ui
- metacubexd
- misskey
- n8n
- overlayed
- pgrok
- pgrok.server
- postcss-cli
- renovate
- rsshub
- siyuan
- sketchybar-app-font
- stylelint-lsp
- surrealist
- syncyomi
- taler-challenger
- taler-merchant
- taler-sync
- taler-wallet-core
- teleport (teleport_16)
- teleport.client (teleport_16.client)
- vencord
- vencord-web-extension
- vesktop
- vikunja
- webcord-vencord
- wrangler
- youtube-music
- zenn-cli

  2 packages built:

- pnpm
- pot
