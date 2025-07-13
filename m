From: "haruki7049" <haruki7049@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cargo-packager: Init at 0.11.5
Date: Sun, 13 Jul 2025 09:27:37 +0000
Message-ID: <424732.rc2203258574@nixpkgs.nixlore.dev>
In-Reply-To: <424732.rc2203231753@nixpkgs.nixlore.dev>
References: <424732@nixpkgs.nixlore.dev> <424732.rc2203231753@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424732#discussion_r2203258574
X-GitHub-Login: haruki7049
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ca/cargo-packager/package.nix b/pkgs/by-name/ca/cargo-packager/package.nix
> @@ -0,0 +1,28 @@
> [...]
> +    homepage = "https://github.com/crabnebula-dev/cargo-packager";
> +    license = with lib.licenses; [
> +      mit
> +      asl20
> +    ];
> +    maintainers = with lib.maintainers; [ haruki7049 ];
> +  };
> +}

resolved by: f4c9aac425250fa46c84331bcd7ecdc16e4d6926
