From: "staticssleever668" <staticssleever668@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opensnitch-ui: fix runtime crash
Date: Fri, 10 Jan 2025 00:07:18 +0000
Message-ID: <372352.rc1909605792@nixpkgs.nixlore.dev>
In-Reply-To: <372352.patch.6029d36956d2@nixpkgs.nixlore.dev>
References: <372352@nixpkgs.nixlore.dev> <372352.patch.6029d36956d2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372352#discussion_r1909605792
X-GitHub-Login: staticssleever668
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/opensnitch-ui/package.nix b/pkgs/by-name/op/opensnitch-ui/package.nix
> @@ -40,6 +40,7 @@ python311Packages.buildPythonApplication rec {
>      qt-material
>      unicode-slugify
>      unidecode
> +    packaging

Nit: the list is not sorted anymore
