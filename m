From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.datadog: 0.51.0 -> 0.52.0
Date: Sat, 19 Jul 2025 18:05:37 +0000
Message-ID: <423845.rc2217398969@nixpkgs.nixlore.dev>
In-Reply-To: <423845.rc2217394774@nixpkgs.nixlore.dev>
References: <423845@nixpkgs.nixlore.dev> <423845.rc2217394774@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423845#discussion_r2217398969
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/datadog/default.nix b/pkgs/development/python-modules/datadog/default.nix
> @@ -1,5 +1,6 @@
>  {
>    lib,
> +  stdenv,

Done. Thanks.
