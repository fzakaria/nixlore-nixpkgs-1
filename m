From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mmdbinspect: init at 0.2.0
Date: Wed, 30 Oct 2024 10:04:47 +0000
Message-ID: <351948.rc1822269425@nixpkgs.nixlore.dev>
In-Reply-To: <351948.patch.ee83760a3353@nixpkgs.nixlore.dev>
References: <351948@nixpkgs.nixlore.dev> <351948.patch.ee83760a3353@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351948#discussion_r1822269425
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mm/mmdbinspect/package.nix b/pkgs/by-name/mm/mmdbinspect/package.nix
> @@ -0,0 +1,37 @@
> [...]
> +
> +  vendorHash = "sha256-HNgofsfMsqXttnrNDIPgLHag+2hqQTREomcesWldpMo=";
> +
> +  ldflags = [
> +    "-s"
> +    "-w"
> +  ];
> +

Would be better to add https://nixos.org/manual/nixpkgs/unstable/#versioncheckhook
