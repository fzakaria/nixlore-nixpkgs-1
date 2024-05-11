From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cli11: pkgs/development -> pkgs/by-name, refactor
Date: Sat, 11 May 2024 16:08:42 +0000
Message-ID: <310676.rc1597471342@nixpkgs.nixlore.dev>
In-Reply-To: <310676.patch.9dd5ff0b82e0@nixpkgs.nixlore.dev>
References: <310676@nixpkgs.nixlore.dev> <310676.patch.9dd5ff0b82e0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310676#discussion_r1597471342
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cl/cli11/package.nix b/pkgs/by-name/cl/cli11/package.nix
> @@ -32,5 +37,4 @@ stdenv.mkDerivation rec {
>      maintainers = with maintainers; [ ];

maybe i could adopt it
