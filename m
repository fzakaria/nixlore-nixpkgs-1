From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kazumi: 1.4.6 -> 1.4.7
Date: Thu, 19 Dec 2024 11:56:19 +0000
Message-ID: <366508.rc1891703325@nixpkgs.nixlore.dev>
In-Reply-To: <366508.patch.32fa0d6dd95a@nixpkgs.nixlore.dev>
References: <366508@nixpkgs.nixlore.dev> <366508.patch.32fa0d6dd95a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366508#discussion_r1891703325
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ka/kazumi/package.nix b/pkgs/by-name/ka/kazumi/package.nix
> @@ -1,33 +1,31 @@
>  {
>    lib,
>    fetchFromGitHub,
> -  flutter324,
> +  flutter327,

optional: consider moving this to all-packages.nix as per https://github.com/NixOS/nixpkgs/tree/master/pkgs/by-name#changing-implicit-attribute-defaults
