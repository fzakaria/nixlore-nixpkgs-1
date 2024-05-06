From: "pyrox0" <pyrox0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] soundconverter: 4.0.3 -> 4.0.5
Date: Mon, 06 May 2024 03:49:55 +0000
Message-ID: <306447.rc1590509116@nixpkgs.nixlore.dev>
In-Reply-To: <306447.rc1579905001@nixpkgs.nixlore.dev>
References: <306447@nixpkgs.nixlore.dev> <306447.rc1579905001@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306447#discussion_r1590509116
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/so/soundconverter/package.nix b/pkgs/by-name/so/soundconverter/package.nix
> @@ -0,0 +1,116 @@
> [...]
> +
> +  nativeBuildInputs = [
> +    intltool
> +    wrapGAppsHook
> +    gobject-introspection
> +  ];
> +
> +  propagatedBuildInputs = [

Removed propagatedBuildInputs
