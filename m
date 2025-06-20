From: "minijackson" <minijackson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: system.autoUpgrade relies on deprecated functionality for flakes
Date: Fri, 20 Jun 2025 16:00:58 +0000
Message-ID: <349734.c2992141246@nixpkgs.nixlore.dev>
In-Reply-To: <349734@nixpkgs.nixlore.dev>
References: <349734@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/349734#issuecomment-2992141246
X-GitHub-Login: minijackson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To add to this issue, `nixos-rebuild-ng` doesn't parse `--update-input` options, so this "recommended" method in the option description and in the wiki may not work in the future.

```
error: unrecognised flag '--update-input'
Try 'nix --help' for more information.
```
