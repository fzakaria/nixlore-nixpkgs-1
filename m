From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mesonlsp: init at 4.2.2
Date: Fri, 03 May 2024 11:34:14 +0000
Message-ID: <269042.rc1589086672@nixpkgs.nixlore.dev>
In-Reply-To: <269042.rc1589086167@nixpkgs.nixlore.dev>
References: <269042@nixpkgs.nixlore.dev> <269042.rc1589086167@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269042#discussion_r1589086672
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/me/mesonlsp/package.nix b/pkgs/by-name/me/mesonlsp/package.nix
> @@ -0,0 +1,171 @@
> [...]
> +    owner = "JCWasmx86";
> +    repo = "mesonlsp";
> +    rev = "v${version}";
> +    hash = "sha256-5dk3fUaqmD2W+MHu8g78RxtbYOmuE4HHVimpHpsKit0=";
> +  };
> +
> +  patches = [
> +    ./patches/disable-tests-that-require-network-access.patch

Fair enough the filename is quite explicit.
