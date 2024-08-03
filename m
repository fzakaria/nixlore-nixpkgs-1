From: "1nv0k32" <1nv0k32@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] alpaca-proxy: init at 2.0.9
Date: Sat, 03 Aug 2024 23:24:17 +0000
Message-ID: <332058.rc1702929998@nixpkgs.nixlore.dev>
In-Reply-To: <332058.rc1702916699@nixpkgs.nixlore.dev>
References: <332058@nixpkgs.nixlore.dev> <332058.rc1702916699@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332058#discussion_r1702929998
X-GitHub-Login: 1nv0k32
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/alpaca-proxy/default.nix b/pkgs/tools/networking/alpaca-proxy/default.nix
> @@ -0,0 +1,37 @@
> [...]
> +    hash = "sha256-Rf8//4FeruVZZ//uba80z20XGUxycwF91Aa09fosRXI=";
> +  };
> +
> +  vendorHash = "sha256-JEiHgyPJvWmtPf8R4aX/qlevfZRdKajre324UsgRm5Y=";
> +
> +  ldflags = [
> +    "-s"
> +    "-w"

Add `BuildVersion` override with ldflags. Thanks for pointing out :D
