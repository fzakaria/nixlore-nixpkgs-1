From: "arthsmn" <arthsmn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ktls-utils: init at 0.10
Date: Mon, 18 Dec 2023 19:36:48 +0000
Message-ID: <275099.rc1430572328@nixpkgs.nixlore.dev>
In-Reply-To: <275099.rc1430280291@nixpkgs.nixlore.dev>
References: <275099@nixpkgs.nixlore.dev> <275099.rc1430280291@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275099#discussion_r1430572328
X-GitHub-Login: arthsmn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/kt/ktls-utils/package.nix b/pkgs/by-name/kt/ktls-utils/package.nix
> @@ -0,0 +1,59 @@
> [...]
> +    libnl
> +  ];
> +
> +  outputs = [ "out" "man" ];
> +
> +  preConfigure = ''
> +    ./autogen.sh
> +  '';

Done.
