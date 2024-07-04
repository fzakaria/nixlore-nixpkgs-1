From: "shivaraj-bh" <shivaraj-bh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] terraform-local: init at 0.18.2
Date: Thu, 04 Jul 2024 06:29:48 +0000
Message-ID: <323981.rc1665194334@nixpkgs.nixlore.dev>
In-Reply-To: <323981.rc1664936334@nixpkgs.nixlore.dev>
References: <323981@nixpkgs.nixlore.dev> <323981.rc1664936334@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323981#discussion_r1665194334
X-GitHub-Login: shivaraj-bh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/terraform-local/default.nix b/pkgs/development/python-modules/terraform-local/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +  pname = "terraform_local";
> +  version = "0.18.2";
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    hash = "sha256-8opiMd6ZxgWRJIDa0vhZJh5bmsO/CaHgGJ4sdEdxZLc=";
> +  };
> +

https://github.com/NixOS/nixpkgs/pull/323981/commits/2fc795043e1c10eb99dff6e96bf2a7d926c9acf1
