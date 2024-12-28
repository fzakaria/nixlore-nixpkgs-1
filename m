From: "4r7if3x" <4r7if3x@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] godini: init at 1.0.0, treegen: init at 1.1.0
Date: Sat, 28 Dec 2024 03:51:12 +0000
Message-ID: <368704.rc1898785766@nixpkgs.nixlore.dev>
In-Reply-To: <368704.rc1898781660@nixpkgs.nixlore.dev>
References: <368704@nixpkgs.nixlore.dev> <368704.rc1898781660@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368704#discussion_r1898785766
X-GitHub-Login: 4r7if3x
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/go/godini/package.nix b/pkgs/by-name/go/godini/package.nix
> @@ -0,0 +1,49 @@
> [...]
> +    updateScript = nix-update-script { };
> +  };
> +
> +  meta = {
> +    changelog = "https://github.com/bilbilak/${pname}/blob/main/CHANGELOG.md";
> +    description = "INI Configuration Management Tool";
> +    homepage = "https://github.com/bilbilak/${pname}";
> +    license = lib.licenses.gpl3;

I noticed that SPDX had set this as deprecated, but I wasn't quite convinced why I have to use a different name. Nevertheless, I'll set it on `gpl3Only` here...
