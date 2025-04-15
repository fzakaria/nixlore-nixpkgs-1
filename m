From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pnpm_10: 10.8.0 -> 10.8.1
Date: Tue, 15 Apr 2025 13:38:06 +0000
Message-ID: <398567.r2768314370@nixpkgs.nixlore.dev>
In-Reply-To: <398567@nixpkgs.nixlore.dev>
References: <398567@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398567#pullrequestreview-2768314370
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 398567`

---
### `x86_64-linux`

  :x: 2 packages failed to build:

- paperless-ngx
- paperless-ngx.dist

  :white_check_mark: 16 packages built:

- aonsoku
- authelia
- fedistar
- homepage-dashboard
- legcord
- pnpm (pnpm_10)
- renovate
- signal-desktop-source
- teleport (teleport_17)
- teleport.client (teleport_17.client)
- teleport_16
- teleport_16.client
- vencord
- vencord-web-extension
- webcord-vencord
- youtube-music

`paperless-ngx` is transitively failing due to `python312Packages.debugpy`, no issues from pnpm side

Reviewed-by: gepbird <gepbird@users.noreply.github.com>
