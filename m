From: "isabelroses" <isabelroses@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ecspresso: init at 2.4.6
Date: Thu, 13 Mar 2025 14:37:44 +0000
Message-ID: <387350.rc1993673004@nixpkgs.nixlore.dev>
In-Reply-To: <387350.patch.770aeb38c873@nixpkgs.nixlore.dev>
References: <387350@nixpkgs.nixlore.dev> <387350.patch.770aeb38c873@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387350#discussion_r1993673004
X-GitHub-Login: isabelroses
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ec/ecspresso/package.nix b/pkgs/by-name/ec/ecspresso/package.nix
> @@ -0,0 +1,50 @@
> [...]
> +  ldflags = [
> +    "-s"
> +    "-w"
> +    "-X main.buildDate=none"
> +    "-X main.Version=${version}"
> +  ];
> +
> +  doCheck = false;

nit: would be good to add a comment as to why checks are disabled
