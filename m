From: "imincik" <imincik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cloudcompare: fix source hash
Date: Sun, 14 Jul 2024 11:52:09 +0000
Message-ID: <326801.rc1677118495@nixpkgs.nixlore.dev>
In-Reply-To: <326801.rc1676821802@nixpkgs.nixlore.dev>
References: <326801@nixpkgs.nixlore.dev> <326801.rc1676821802@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326801#discussion_r1677118495
X-GitHub-Login: imincik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/cloudcompare/default.nix b/pkgs/applications/graphics/cloudcompare/default.nix
> @@ -31,7 +31,7 @@ mkDerivation rec {
>      owner = "CloudCompare";
>      repo = "CloudCompare";
>      rev = "v${version}";
> -    hash = "sha256-KVbFGim2Nqhs5PAQiBNTmJStmnEINTeopiqqEBBniHc=";
> +    hash = "sha256-a/0lf3Mt5ZpLFRM8jAoqZer8pY1ROgPRY4dPt34Bk3E=";

@sikmir , any idea why we hash was different between our computers ?
