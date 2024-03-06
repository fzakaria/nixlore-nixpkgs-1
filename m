From: "FireSquid6" <FireSquid6@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] dotcopy: init at 0.2.14
Date: Wed, 06 Mar 2024 01:33:57 +0000
Message-ID: <293622.rc1513699830@nixpkgs.nixlore.dev>
In-Reply-To: <293622.rc1513695949@nixpkgs.nixlore.dev>
References: <293622@nixpkgs.nixlore.dev> <293622.rc1513695949@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293622#discussion_r1513699830
X-GitHub-Login: FireSquid6
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/do/dotcopy/package.nix b/pkgs/by-name/do/dotcopy/package.nix
> @@ -0,0 +1,29 @@
> [...]
> +, fetchzip
> +}:
> +
> +buildGoModule rec {
> +  pname = "dotcopy";
> +  version = "0.2.14";
> +
> +  src = fetchzip {

I was originally using fetchFromGitHub and it wasn't working. Details of my suffering are here: [https://discourse.nixos.org/t/buildgomodule-fails-due-to-invalid-go-version/40823](https://discourse.nixos.org/t/buildgomodule-fails-due-to-invalid-go-version/40823)
