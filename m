From: "Guanran928" <Guanran928@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/pixivfe: init
Date: Mon, 17 Jun 2024 06:29:48 +0000
Message-ID: <308720.c2172389315@nixpkgs.nixlore.dev>
In-Reply-To: <308720@nixpkgs.nixlore.dev>
References: <308720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308720#issuecomment-2172389315
X-GitHub-Login: Guanran928
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I forgot to ask but, have you passed the new nix files through `nixfmt-rtf-style` ?

I did.
```
nixpkgs on  pixivfe [$] took 3s
❯ nixfmt nixos/modules/services/web-apps/pixivfe.nix
[WARN] - (starship::utils): Executing command "/etc/profiles/per-user/guanranwang/bin/git" timed out.
[WARN] - (starship::utils): You can set command_timeout in your config to a higher value to allow longer-running commands to keep executing.

nixpkgs on  pixivfe [$]
❯ nixfmt pkgs/by-name/pi/pixivfe/package.nix

nixpkgs on  pixivfe [$]
❯ git diff
───────┬───────────────────────────────────────────────────────────────────────────────────────────────────────────────
       │ STDIN   <EMPTY>
───────┴───────────────────────────────────────────────────────────────────────────────────────────────────────────────

nixpkgs on  pixivfe [$]
❯
```
