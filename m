From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.prometheus-client: ignore tests that fail in darwin sandbox
Date: Sat, 11 Jan 2025 10:42:59 +0000
Message-ID: <370974.rc1911962701@nixpkgs.nixlore.dev>
In-Reply-To: <370974.patch.6b4c745a8bb9@nixpkgs.nixlore.dev>
References: <370974@nixpkgs.nixlore.dev> <370974.patch.6b4c745a8bb9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370974#discussion_r1911962701
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/prometheus-client/default.nix b/pkgs/development/python-modules/prometheus-client/default.nix
> @@ -1,5 +1,6 @@
>  {
>    lib,
> +  stdenvNoCC,

I think it's fine to use the regular `stdenv` here.
