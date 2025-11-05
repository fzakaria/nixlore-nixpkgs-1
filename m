From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: 'nixos-rebuild edit' stopped working
Date: Wed, 05 Nov 2025 17:52:26 +0000
Message-ID: <335224.c3492582982@nixpkgs.nixlore.dev>
In-Reply-To: <335224@nixpkgs.nixlore.dev>
References: <335224@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/335224#issuecomment-3492582982
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not sure if you're using a Flakes or non-Flakes configuration, but assuming the later since I am not sure this command ever worked correctly with Flakes:
```
# nixos-rebuild-ng
$ nixos-rebuild edit --no-flake
<editor opened /etc/nixos/default.nix>
error: file 'nixos-config' was not found in the Nix search path (add it using $NIX_PATH or -I)
```
So I am assuming that this is fixed in `nixos-rebuild-ng`. Will close this issue, feel free to re-open it if this is still an issue.
