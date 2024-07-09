From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cmd-polkit: init at 0.3.0
Date: Tue, 09 Jul 2024 04:18:02 +0000
Message-ID: <325518.rc1669663041@nixpkgs.nixlore.dev>
In-Reply-To: <325518.patch.9499694330db@nixpkgs.nixlore.dev>
References: <325518@nixpkgs.nixlore.dev> <325518.patch.9499694330db@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325518#discussion_r1669663041
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cm/cmd-polkit/package.nix b/pkgs/by-name/cm/cmd-polkit/package.nix
> @@ -0,0 +1,49 @@
> [...]
> +  cmake,
> +  json-glib,
> +  polkit,
> +  gtk3,
> +  pkg-config
> +}:
> +
> +stdenv.mkDerivation rec {

Using `rec`ursion is discouraged, use `finalAttrs` instead
