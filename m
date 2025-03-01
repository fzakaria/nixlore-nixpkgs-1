From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rebels-in-the-sky: init at 1.0.29
Date: Sat, 01 Mar 2025 19:40:59 +0000
Message-ID: <385836.rc1976480299@nixpkgs.nixlore.dev>
In-Reply-To: <385836.patch.35f207236894@nixpkgs.nixlore.dev>
References: <385836@nixpkgs.nixlore.dev> <385836.patch.35f207236894@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385836#discussion_r1976480299
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/re/rebels-in-the-sky/package.nix b/pkgs/by-name/re/rebels-in-the-sky/package.nix
> @@ -0,0 +1,72 @@
> [...]
> +  # Permission denied: '/homeless-shelter'
> +  preCheck = ''
> +    export HOME=$(mktemp -d)
> +  '';
> +
> +  useFetchCargoVendor = true;
> +  cargoHash = "sha256-ZRxq6/mgXZ33o1AEHnSOt4HJAI1y+F+ysVNvvbb9M28=";
> +

add versionCheckHook
