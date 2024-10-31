From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312Packages.{pycvc,pypicohsm}: init
Date: Thu, 31 Oct 2024 14:10:27 +0000
Message-ID: <340589.rc1824545711@nixpkgs.nixlore.dev>
In-Reply-To: <340589.patch.c11d130eb7c4@nixpkgs.nixlore.dev>
References: <340589@nixpkgs.nixlore.dev> <340589.patch.c11d130eb7c4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340589#discussion_r1824545711
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pypicohsm/default.nix b/pkgs/development/python-modules/pypicohsm/default.nix
> @@ -0,0 +1,39 @@
> [...]
> +    owner = "polhenarejos";
> +    repo = "pypicohsm";
> +    rev = "83cb202aa73ec3c8aab45e2c5abcd42e4582bd39";
> +    hash = "sha256-glx0O70B+5UcMbjuK5MOHj2hPn9kqOP2v3pXPvXIIco=";
> +  };
> +
> +  propagatedBuildInputs = (
> +    with python3.pkgs;

```suggestion
```
