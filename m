From: "l0b0" <l0b0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] aws-azure-login: Link Puppeteer to Chromium
Date: Mon, 15 Jan 2024 09:17:29 +0000
Message-ID: <272592.rc1452106461@nixpkgs.nixlore.dev>
In-Reply-To: <272592.rc1452055857@nixpkgs.nixlore.dev>
References: <272592@nixpkgs.nixlore.dev> <272592.rc1452055857@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272592#discussion_r1452106461
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/aw/aws-azure-login/package.nix b/pkgs/by-name/aw/aws-azure-login/package.nix
> @@ -1,13 +1,15 @@
>  { lib
>  , stdenv
> +, callPackage

It's now used.
