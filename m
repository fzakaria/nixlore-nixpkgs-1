From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: buildGoModule: refactor stripping
Date: Sun, 03 May 2026 23:14:34 +0000
Message-ID: <346380.c4367417342@nixpkgs.nixlore.dev>
In-Reply-To: <346380@nixpkgs.nixlore.dev>
References: <346380@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/346380#issuecomment-4367417342
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> * [ ]  Update nix-init to not set `-s` flag
> * [ ]  Update `buildGoModule` to strip with `-s` flag by default, to drop `-s` when `dontStrip = true`, throw warning if flag is parsed from outside
> * [ ]  Remove all occurrences of `-s` in nixpkgs

Did `-s` end up getting handled? I didn't see any code for it, maybe I missed it though.
