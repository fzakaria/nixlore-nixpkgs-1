From: "CherryKitten" <CherryKitten@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gungnir: init at 1.0.8
Date: Wed, 15 May 2024 09:51:40 +0000
Message-ID: <311881.rc1601328771@nixpkgs.nixlore.dev>
In-Reply-To: <311881.rc1601312688@nixpkgs.nixlore.dev>
References: <311881@nixpkgs.nixlore.dev> <311881.rc1601312688@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311881#discussion_r1601328771
X-GitHub-Login: CherryKitten
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gu/gungnir/package.nix b/pkgs/by-name/gu/gungnir/package.nix
> @@ -0,0 +1,29 @@
> [...]
> +  };
> +
> +  vendorHash = "sha256-r2aU59L0fnSdc/lpR04K/GQ1eZ7ihV+tKlyuS6sPX2o=";
> +
> +  ldflags = [ "-s" "-w" ];
> +
> +  meta = with lib; {
> +    description = "command-line tool that continuously monitors certificate transparency (CT) logs for newly issued SSL/TLS certificates.";

Updated, thanks! Seems like I overlooked the part with the conventions for the meta attributes ^^
