From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] c99sh: init at 1.1.1
Date: Fri, 04 Jul 2025 07:08:04 +0000
Message-ID: <422311.rc2184586031@nixpkgs.nixlore.dev>
In-Reply-To: <422311.rc2184553769@nixpkgs.nixlore.dev>
References: <422311@nixpkgs.nixlore.dev> <422311.rc2184553769@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422311#discussion_r2184586031
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/c9/c99sh/package.nix b/pkgs/by-name/c9/c99sh/package.nix
> @@ -0,0 +1,48 @@
> [...]
> +  bash,
> +  coreutils,
> +  gnused,
> +}:
> +
> +stdenvNoCC.mkDerivation {
> +  pname = "c99sh";
> +  version = "unstable-2024-02-12";

Yup, required
