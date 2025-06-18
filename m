From: "dtomvan" <dtomvan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] awf: 1.4.0 -> 3.0.0
Date: Wed, 18 Jun 2025 20:12:25 +0000
Message-ID: <417475.rc2155414731@nixpkgs.nixlore.dev>
In-Reply-To: <417475.patch.1f1b9885e7df@nixpkgs.nixlore.dev>
References: <417475@nixpkgs.nixlore.dev> <417475.patch.1f1b9885e7df@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417475#discussion_r2155414731
X-GitHub-Login: dtomvan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/aw/awf/package.nix b/pkgs/by-name/aw/awf/package.nix
> @@ -29,23 +32,54 @@ stdenv.mkDerivation rec {
>    buildInputs = [
>      gtk2
>      gtk3
> +    gtk4
>    ];
>  
> +  configureFlags = [ "--disable-gtk5" ];

~~gtk5 doesn't exist yet.~~ [they do have an option for it somehow](https://github.com/luigifab/awf-extended/blob/8dea93f78f04f570acf498766d88aa42a34593a1/configure.ac#L16)
