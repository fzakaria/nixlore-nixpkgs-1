From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nix-web: 0.1.0 -> 0.2.0
Date: Sat, 13 Jan 2024 15:23:19 +0000
Message-ID: <269716.rc1451552491@nixpkgs.nixlore.dev>
In-Reply-To: <269716.rc1404653761@nixpkgs.nixlore.dev>
References: <269716@nixpkgs.nixlore.dev> <269716.rc1404653761@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269716#discussion_r1451552491
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ni/nix-web/package.nix b/pkgs/by-name/ni/nix-web/package.nix
> @@ -3,24 +3,26 @@
>  , fetchFromGitea
>  , pkg-config
>  , openssl
> -, nix
> +, nixVersions
> +, nixVersion ? "nix_2_17"

Feel free to send a follow up PR, I didn't want you to be blocked on those considerations :)
