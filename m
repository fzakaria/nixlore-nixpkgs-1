From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python312Packages.dmt-core: init at 2.1.0
Date: Thu, 22 Aug 2024 13:42:41 +0000
Message-ID: <336002.rc1727087215@nixpkgs.nixlore.dev>
In-Reply-To: <336002.patch.26f54e81f9e7@nixpkgs.nixlore.dev>
References: <336002@nixpkgs.nixlore.dev> <336002.patch.26f54e81f9e7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336002#discussion_r1727087215
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/verilogae/default.nix b/pkgs/development/python-modules/verilogae/default.nix
> @@ -0,0 +1,53 @@
> [...]
> +    sha256 = "QsEVq/4c44xCkovOhXOj8Zh6rp4Ipq+NGjbTW25Fd6E=";
> +  };
> +
> +  format = "other";
> +
> +  unpackPhase = ''
> +    tmp_dir=$(mktemp -d)
> +    mkdir -p $out/lib/python3.11/site-packages

```suggestion
    mkdir -p $out/${python.sitePackages}
```
