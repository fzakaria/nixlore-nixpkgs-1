From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/public-inbox: enable and test confinement
Date: Fri, 24 Jan 2025 10:32:39 +0000
Message-ID: <311181.rc1928475334@nixpkgs.nixlore.dev>
In-Reply-To: <311181.rc1928351790@nixpkgs.nixlore.dev>
References: <311181@nixpkgs.nixlore.dev> <311181.rc1928351790@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311181#discussion_r1928475334
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/public-inbox.nix b/nixos/tests/public-inbox.nix
> @@ -10,7 +10,6 @@ import ./make-test-python.nix (
>        install -D -t $out key.pem cert.pem
>      '';
>  
> -    # Git repositories paths in Gitolite.

Ah okay, thanks! Should probably be a separate commit since it's not related to testing confinement.
