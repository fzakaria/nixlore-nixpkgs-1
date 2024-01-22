From: "fedeinthemix" <fedeinthemix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fastcap: init at 2.0
Date: Mon, 22 Jan 2024 13:05:48 +0000
Message-ID: <282133.rc1461836253@nixpkgs.nixlore.dev>
In-Reply-To: <282133.rc1460544279@nixpkgs.nixlore.dev>
References: <282133@nixpkgs.nixlore.dev> <282133.rc1460544279@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/282133#discussion_r1461836253
X-GitHub-Login: fedeinthemix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fa/fastcap/package.nix b/pkgs/by-name/fa/fastcap/package.nix
> @@ -0,0 +1,88 @@
> [...]
> +    "SHELL=sh"
> +    "all"
> +  ];
> +
> +  postBuild = ''
> +    make manual
> +    pushd doc
> +    find -name '*.dvi' -exec dvipdf {} \;

I read the user guide and is perfectly usable. I'll keep it as it is.
