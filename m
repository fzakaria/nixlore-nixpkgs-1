From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] snippetexpander: init at 1.0.1
Date: Mon, 04 Dec 2023 21:57:22 +0000
Message-ID: <269750.rc1414556380@nixpkgs.nixlore.dev>
In-Reply-To: <269750.rc1413184463@nixpkgs.nixlore.dev>
References: <269750@nixpkgs.nixlore.dev> <269750.rc1413184463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269750#discussion_r1414556380
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sn/snippetexpander/package.nix b/pkgs/by-name/sn/snippetexpander/package.nix
> @@ -0,0 +1,53 @@
> [...]
> +    rev = "v${version}";
> +    hash = "sha256-y3TJ+L3kXYfZFzAD1vmhvP6Yarctu5LHq/74005h8sI=";
> +  };
> +
> +  vendorHash = "sha256-wSAho59yxcXTu1zQ5x783HT4gtfSM4GdsOEeC1wfHhE=";
> +
> +  proxyVendor = true;
> +

We usually only set it when paths don't work on case insensitive file systems but if you are sure fine for me
