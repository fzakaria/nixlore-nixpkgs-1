From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] klong: init at 20221212
Date: Thu, 19 Sep 2024 09:09:18 +0000
Message-ID: <341279.rc1766468436@nixpkgs.nixlore.dev>
In-Reply-To: <341279.patch.9e4efdd76b3a@nixpkgs.nixlore.dev>
References: <341279@nixpkgs.nixlore.dev> <341279.patch.9e4efdd76b3a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341279#discussion_r1766468436
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/kl/klong/package.nix b/pkgs/by-name/kl/klong/package.nix
> @@ -0,0 +1,50 @@
> [...]
> +    url = "https://t3x.org/klong/klong${version}.tgz";
> +    hash = "sha256-XhpIdyKKPGQ6mdv9LXPmC8P6hW4mFawv54yANw5/lrQ=";
> +  };
> +
> +  docs = fetchFromSourcehut {
> +    owner = "~nut";
> +    repo = "klong-docs";
> +    hash = "sha256-ASrkk7bcrXB3WT4rkSKOl4nop2UtQXekJ0pCgIpQEjU=";

you are missing `rev` here
