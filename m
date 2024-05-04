From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gyb: 1.80 -> 1.81
Date: Sat, 04 May 2024 17:23:04 +0000
Message-ID: <307668.rc1590038234@nixpkgs.nixlore.dev>
In-Reply-To: <307668.patch.b81440020ef2@nixpkgs.nixlore.dev>
References: <307668@nixpkgs.nixlore.dev> <307668.patch.b81440020ef2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307668#discussion_r1590038234
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/backup/gyb/default.nix b/pkgs/tools/backup/gyb/default.nix
> @@ -1,22 +1,21 @@
> [...]
>  
> -python3Packages.buildPythonApplication rec {
> +python3.pkgs.buildPythonApplication rec {
>    pname = "gyb";
> -  version = "1.80";
> -  format = "other";
> +  version = "1.81";
> +  pyproject = false;

Format other is the preferred way.
