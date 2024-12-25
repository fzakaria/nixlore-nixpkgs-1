From: "xiaoxiangmoe" <xiaoxiangmoe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] copywrite: init at 0.19.0
Date: Wed, 25 Dec 2024 19:37:10 +0000
Message-ID: <349654.rc1897458675@nixpkgs.nixlore.dev>
In-Reply-To: <349654.patch.613babf6a65d@nixpkgs.nixlore.dev>
References: <349654@nixpkgs.nixlore.dev> <349654.patch.613babf6a65d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349654#discussion_r1897458675
X-GitHub-Login: xiaoxiangmoe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/copywrite/package.nix b/pkgs/by-name/co/copywrite/package.nix
> @@ -0,0 +1,59 @@
> [...]
> +  '';
> +
> +  passthru.tests.version = testers.testVersion {
> +    package = copywrite;
> +    command = "copywrite --version";
> +    version = "${version}-${shortCommitHash}";
> +  };
> +

Maybe also add `passthru.updateScript` for auto update?
