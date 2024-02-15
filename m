From: "stepbrobd" <stepbrobd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] spacedrive: 0.1.4 -> 0.2.4
Date: Thu, 15 Feb 2024 23:08:22 +0000
Message-ID: <287495.rc1491773932@nixpkgs.nixlore.dev>
In-Reply-To: <287495.patch.94908e262b49@nixpkgs.nixlore.dev>
References: <287495@nixpkgs.nixlore.dev> <287495.patch.94908e262b49@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287495#discussion_r1491773932
X-GitHub-Login: stepbrobd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sp/spacedrive/package.nix b/pkgs/by-name/sp/spacedrive/package.nix
> @@ -9,22 +9,23 @@
>  
>  let
>    pname = "spacedrive";
> -  version = "0.1.4";
> +  version = "0.2.4";
> +  name = "${pname}-${version}";

Not needed

See https://github.com/NixOS/nixpkgs/issues/103997
