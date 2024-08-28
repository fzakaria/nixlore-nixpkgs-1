From: "donovanglover" <donovanglover@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] filius: init at 2.6.1
Date: Wed, 28 Aug 2024 22:52:24 +0000
Message-ID: <326102.rc1735370183@nixpkgs.nixlore.dev>
In-Reply-To: <326102.patch.70886e2f52c8@nixpkgs.nixlore.dev>
References: <326102@nixpkgs.nixlore.dev> <326102.patch.70886e2f52c8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326102#discussion_r1735370183
X-GitHub-Login: donovanglover
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fi/filius/package.nix b/pkgs/by-name/fi/filius/package.nix
> @@ -0,0 +1,126 @@
> [...]
> +  icon32 = fetchurl {
> +    url = "https://gitlab.com/filius1/filius/-/raw/09fa7d5bdc60d5b4a2ab0e24311d54516a400913/src/deb/filius32.png";
> +    sha256 = "sha256-sVsViRALhiVJFSxfVb9K6Q4M7Y2UEvZh6oOB9BQumh8=";
> +  };
> +  mimetype_xml = fetchurl {
> +    url = "https://gitlab.com/filius1/filius/-/raw/09fa7d5bdc60d5b4a2ab0e24311d54516a400913/src/deb/application-filius-project.xml";
> +    sha256 = "sha256-tChNuWlMuQtGeavQm12FDXCacfPTzFY8p/646WZnHDI=";
> +  };

```suggestion
```
Let's make things easier by using the [existing](https://gitlab.com/filius1/filius/-/blob/master/src/deb/filius32.png) [files](https://gitlab.com/filius1/filius/-/blob/master/src/deb/application-filius-project.xml) in the source code.
