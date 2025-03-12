From: "theoparis" <theoparis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] brush: init at 0.2.15
Date: Wed, 12 Mar 2025 02:41:00 +0000
Message-ID: <382795.c2716252228@nixpkgs.nixlore.dev>
In-Reply-To: <382795@nixpkgs.nixlore.dev>
References: <382795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382795#issuecomment-2716252228
X-GitHub-Login: theoparis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@kachick Does this work with NixOS? I currently get the following with `shell = pkgs.brush;` in my nixos configuration :confused:
```
┃        error: /nix/store/0raph6sp99vmw1rjym3ap2w33561qw17-brush-0.2.15 is not a shell package
```
Edit: seems like there needs to be a new PR to add `passthru.shellPath = "/bin/brush"`.
