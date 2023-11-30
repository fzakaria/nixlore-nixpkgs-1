From: "jankaifer" <jankaifer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add package keymapp
Date: Thu, 30 Nov 2023 17:50:43 +0000
Message-ID: <268299.rc1411067990@nixpkgs.nixlore.dev>
In-Reply-To: <268299.rc1398260499@nixpkgs.nixlore.dev>
References: <268299@nixpkgs.nixlore.dev> <268299.rc1398260499@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268299#discussion_r1411067990
X-GitHub-Login: jankaifer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/keymapp/default.nix b/pkgs/applications/misc/keymapp/default.nix
> @@ -0,0 +1,62 @@
> [...]
> +      runHook preInstall
> +
> +      mkdir -p $out/share/applications
> +      mkdir -p $out/opt
> +      mkdir -p $out/bin
> +
> +      install -m755 -D keymapp $out/opt/${pname}_bin
> +      substitute ${bashWrapper} $out/bin/${pname} --subst-var out

Thanks for the suggestion. Did it like that :+1:
