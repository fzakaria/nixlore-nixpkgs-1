From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] likwid: init at 5.3.0
Date: Wed, 10 Jan 2024 13:54:59 +0000
Message-ID: <280017.rc1447418265@nixpkgs.nixlore.dev>
In-Reply-To: <280017.rc1447330088@nixpkgs.nixlore.dev>
References: <280017@nixpkgs.nixlore.dev> <280017.rc1447330088@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/280017#discussion_r1447418265
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/likwid/package.nix b/pkgs/by-name/li/likwid/package.nix
> @@ -0,0 +1,41 @@
> [...]
> +    hash = "sha256-wpDlVMQlMSSsKriwVuFO5NI5ZrjJ+/oQuoH3WuVDzk4=";
> +  };
> +
> +  nativeBuildInputs = [ perl ];
> +
> +  hardeningDisable = [ "format" ];
> +
> +  preBuild = ''

Point 1. is done.
Regarding point 2., I’ve used patch files & `substituteAll` instead `substituteInPlace`.
For point 3., see my earlier post below.
