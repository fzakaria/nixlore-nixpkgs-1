From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.howdoi: remove broken mark on darwin and remove one bad test case
Date: Sat, 31 Aug 2024 13:41:57 +0000
Message-ID: <335138.rc1739718245@nixpkgs.nixlore.dev>
In-Reply-To: <335138.patch.62a30ca4917d@nixpkgs.nixlore.dev>
References: <335138@nixpkgs.nixlore.dev> <335138.patch.62a30ca4917d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335138#discussion_r1739718245
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/howdoi/default.nix b/pkgs/development/python-modules/howdoi/default.nix
> @@ -31,6 +31,13 @@ buildPythonPackage rec {
>      hash = "sha256-u0k+h7Sp2t/JUnfPqRzDpEA+vNXB7CpyZ/SRvk+B9t0=";
>    };
>  
> +  patches = [

Please add a comment explaining what this patch does.
