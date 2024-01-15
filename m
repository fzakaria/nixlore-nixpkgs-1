From: "imincik" <imincik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] aws-azure-login: Link Puppeteer to Chromium
Date: Mon, 15 Jan 2024 08:29:33 +0000
Message-ID: <272592.rc1452055857@nixpkgs.nixlore.dev>
In-Reply-To: <272592.patch.44896b15cb8c@nixpkgs.nixlore.dev>
References: <272592@nixpkgs.nixlore.dev> <272592.patch.44896b15cb8c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272592#discussion_r1452055857
X-GitHub-Login: imincik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/aw/aws-azure-login/package.nix b/pkgs/by-name/aw/aws-azure-login/package.nix
> @@ -1,13 +1,15 @@
>  { lib
>  , stdenv
> +, callPackage

remove unused `callPackage`
