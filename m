From: "iFreilicht" <iFreilicht@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] persepolis: 3.2.0 -> 4.0.1
Date: Tue, 05 Mar 2024 15:50:45 +0000
Message-ID: <292837.rc1513067325@nixpkgs.nixlore.dev>
In-Reply-To: <292837.rc1511830475@nixpkgs.nixlore.dev>
References: <292837@nixpkgs.nixlore.dev> <292837.rc1511830475@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292837#discussion_r1513067325
X-GitHub-Login: iFreilicht
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/persepolis/default.nix b/pkgs/tools/networking/persepolis/default.nix
> @@ -18,33 +18,26 @@
> [...]
>  
>    # see: https://github.com/persepolisdm/persepolis/blob/3.2.0/setup.py#L130
>    doCheck = false;
>  
> -  preBuild=
>    # Make setup automatic
> -  ''
> +  preBuild= ''

Ah, good point. I actually ran nixpkgs-fmt on the whole file, forgot to do that before.
