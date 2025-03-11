From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rebels-in-the-sky: init at 1.0.29
Date: Tue, 11 Mar 2025 09:21:03 +0000
Message-ID: <385836.rc1988775981@nixpkgs.nixlore.dev>
In-Reply-To: <385836.patch.35f207236894@nixpkgs.nixlore.dev>
References: <385836@nixpkgs.nixlore.dev> <385836.patch.35f207236894@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385836#discussion_r1988775981
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/re/rebels-in-the-sky/package.nix b/pkgs/by-name/re/rebels-in-the-sky/package.nix
> @@ -0,0 +1,81 @@
> [...]
> +    hash = "sha256-rWBaD4nxSmr1RZRbc51Sz9Xl2Te2yv4HNuFqWj8KayM=";
> +  };
> +
> +  nativeBuildInputs = [
> +    cmake
> +    pkg-config
> +    # Some tests write to home dir
> +    writableTmpDirAsHomeHook

Then, it should go in `nativeCheckInputs`.
