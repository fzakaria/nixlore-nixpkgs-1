From: "smancill" <smancill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] csvtk: init at 0.30.0
Date: Fri, 23 Aug 2024 14:25:34 +0000
Message-ID: <328866.rc1729066820@nixpkgs.nixlore.dev>
In-Reply-To: <328866.rc1728105430@nixpkgs.nixlore.dev>
References: <328866@nixpkgs.nixlore.dev> <328866.rc1728105430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328866#discussion_r1729066820
X-GitHub-Login: smancill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cs/csvtk/package.nix b/pkgs/by-name/cs/csvtk/package.nix
> @@ -0,0 +1,31 @@
> [...]
> +  ...
> +}:
> +let
> +  version = "0.30.0";
> +in
> +buildGoModule {
> +  pname = "csvtk";
> +  inherit version;

Oh, OK, I wasn't aware. So many new rules.
