From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] update smtml and owi, remove unneeded deps for owi
Date: Tue, 08 Jul 2025 15:02:12 +0000
Message-ID: <423496.rc2192768379@nixpkgs.nixlore.dev>
In-Reply-To: <423496.patch.1df8245c2a52@nixpkgs.nixlore.dev>
References: <423496@nixpkgs.nixlore.dev> <423496.patch.1df8245c2a52@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423496#discussion_r2192768379
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/smtml/default.nix b/pkgs/development/ocaml-modules/smtml/default.nix
> @@ -25,7 +25,7 @@
>  
>  buildDunePackage rec {
>    pname = "smtml";
> -  version = "0.7.0";
> +  version = "0.8.0";

When you change this, you must also adapt the `hash` in the `src` attribute below. If you cannot guess the value (by divine inspiration or whatever), start with an empty string, and use `nix` to build your package: it will kindly give you the correct value.
