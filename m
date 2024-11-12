From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] catalyst-browser: init at 3.9.4
Date: Tue, 12 Nov 2024 15:43:12 +0000
Message-ID: <350552.rc1838331750@nixpkgs.nixlore.dev>
In-Reply-To: <350552@nixpkgs.nixlore.dev>
References: <350552@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350552#discussion_r1838331750
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ca/catalyst/package.nix b/pkgs/by-name/ca/catalyst/package.nix
> @@ -0,0 +1,86 @@
> [...]
> +    url = "https://github.com/CatalystDevOrg/Catalyst/releases/download/v${version}/catalyst-${version}.AppImage";
> +    hash = "sha256-6t1RAxmRc/1fAQT4Qnd42kh3cxgRZr74k8gwebTb0Ic=";
> +    name = "${pname}-${version}.AppImage";
> +  };
> +
> +  buildInputs = [
> +    asar
> +  ];

```suggestion
```
