From: "justDeeevin" <justDeeevin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] posting: init at 2.3.0
Date: Tue, 14 Jan 2025 13:03:37 +0000
Message-ID: <353386.rc1914778062@nixpkgs.nixlore.dev>
In-Reply-To: <353386.patch.8fa08cdc675e@nixpkgs.nixlore.dev>
References: <353386@nixpkgs.nixlore.dev> <353386.patch.8fa08cdc675e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353386#discussion_r1914778062
X-GitHub-Login: justDeeevin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/po/posting/package.nix b/pkgs/by-name/po/posting/package.nix
> @@ -0,0 +1,50 @@
> [...]
> +    sha256 = "sha256-lL85gJxFw8/e8Js+UCE9VxBMcmWRUkHh8Cq5wTC93KA=";
> +  };
> +
> +  pythonRelaxDeps = true;
> +
> +  nativeBuildInputs = [ python3Packages.hatchling ];
> +
> +  dependencies =

Would make sense to put a `with python3Packages;` here
