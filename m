From: "marcin-serwin" <marcin-serwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rebels-in-the-sky: init at 1.0.29
Date: Sun, 02 Mar 2025 10:51:12 +0000
Message-ID: <385836.rc1976597160@nixpkgs.nixlore.dev>
In-Reply-To: <385836.rc1976480299@nixpkgs.nixlore.dev>
References: <385836@nixpkgs.nixlore.dev> <385836.rc1976480299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385836#discussion_r1976597160
X-GitHub-Login: marcin-serwin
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

Done
