From: "mikatammi" <mikatammi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: maintainers/scripts/haskell/regenerate-transitive-broken-packages.sh got broken by Nix 2.25 or 2.26
Date: Fri, 12 Sep 2025 14:16:01 +0000
Message-ID: <400784.c3285467216@nixpkgs.nixlore.dev>
In-Reply-To: <400784@nixpkgs.nixlore.dev>
References: <400784@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/400784#issuecomment-3285467216
X-GitHub-Login: mikatammi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm able to reproduce this with Nix 2.28.5
```
$ maintainers/scripts/haskell/regenerate-transitive-broken-packages.sh
error: access to absolute path '/home/myhomedir/.local' is forbidden in restricted mode
```
