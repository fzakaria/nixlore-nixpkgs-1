From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pnpm: 9.12.3 -> 9.14.2
Date: Thu, 14 Nov 2024 08:57:54 +0000
Message-ID: <355664.c2475767317@nixpkgs.nixlore.dev>
In-Reply-To: <355664@nixpkgs.nixlore.dev>
References: <355664@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355664#issuecomment-2475767317
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 355664`

---
### `x86_64-linux`

  :x: 1 package failed to build:

- gitbutler

  :white_check_mark: 54 packages built:

- astro-language-server
- authelia
- autoprefixer
- cdxgen
- clash-verge-rev
- daed
- en-croissant
- equibop
- equicord
- follow
- goofcord
- gui-for-clash
- gui-for-singbox
- heroic
- heroic-unwrapped
- homebox
- legcord
- lemmy-ui
- metacubexd
- misskey
- modrinth-app
- modrinth-app-unwrapped
- n8n
- overlayed
- pgrok
- pgrok.server
- pnpm (pnpm_9)
- podman-desktop
- postcss-cli
- pot
- renovate
- rsshub
- shadcn
- siyuan
- sketchybar-app-font
- stylelint-lsp
- surrealist
- syncyomi
- tabby-agent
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
- wealthfolio
- webcord-vencord
- wrangler
- youtube-music
- zenn-cli

`gitbutler` fails on master too.

I'm not sure why ofborg-eval [falied](https://gist.github.com/GrahamcOfBorg/3923439680a74d759ad5a5934e4bb469), maybe just needs a rebase?
