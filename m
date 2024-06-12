From: "slashformotion" <slashformotion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] tbump: init at 6.11.0
Date: Wed, 12 Jun 2024 18:53:45 +0000
Message-ID: <318548.rc1636942476@nixpkgs.nixlore.dev>
In-Reply-To: <318548.rc1635478411@nixpkgs.nixlore.dev>
References: <318548@nixpkgs.nixlore.dev> <318548.rc1635478411@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318548#discussion_r1636942476
X-GitHub-Login: slashformotion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/tbump/default.nix b/pkgs/development/tools/tbump/default.nix
> @@ -0,0 +1,48 @@
> [...]
> +    poetry-core
> +  ];
> +
> +  propagatedBuildInputs = [
> +    docopt
> +    schema
> +    packaging
> +    poetry-core

I removed it
