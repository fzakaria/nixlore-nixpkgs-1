From: "caspervk" <caspervk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fishPlugins.pure: 4.11.0 -> 4.11.2
Date: Sat, 24 May 2025 14:21:34 +0000
Message-ID: <408917.c2906858742@nixpkgs.nixlore.dev>
In-Reply-To: <408917@nixpkgs.nixlore.dev>
References: <408917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408917#issuecomment-2906858742
X-GitHub-Login: caspervk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think this is broken.

https://github.com/pure-fish/pure/pull/357 adds

```
source $__fish_config_dir/functions/_pure_prompt_new_line.fish
```
where `$__fish_config_dir=~/.config/fish`, but `_pure_prompt_new_line.fish` is in the nix store, not the user's home dir.
