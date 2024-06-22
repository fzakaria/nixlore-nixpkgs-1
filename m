From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] Re-add grab-site with updates to dependencies for python 3.12
Date: Sat, 22 Jun 2024 08:19:46 +0000
Message-ID: <321601.rc1649600397@nixpkgs.nixlore.dev>
In-Reply-To: <321601.patch.f1d601d3d426@nixpkgs.nixlore.dev>
References: <321601@nixpkgs.nixlore.dev> <321601.patch.f1d601d3d426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321601#discussion_r1649600397
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/backup/grab-site/default.nix b/pkgs/tools/backup/grab-site/default.nix
> @@ -0,0 +1,47 @@
> [...]
> +    autobahn
> +    fb-re2
> +    websockets
> +    faust-cchardet
> +  ];
> +
> +  checkPhase = ''
> +    export PATH=$PATH:$out/bin

isn't  $out is still empty during checkPhase ?
