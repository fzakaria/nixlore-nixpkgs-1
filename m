From: "charludo" <charludo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] protoc-gen-go-ttrpc: init at 1.2.7
Date: Mon, 23 Jun 2025 12:31:05 +0000
Message-ID: <419234.rc2161510177@nixpkgs.nixlore.dev>
In-Reply-To: <419234.rc2161506600@nixpkgs.nixlore.dev>
References: <419234@nixpkgs.nixlore.dev> <419234.rc2161506600@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419234#discussion_r2161510177
X-GitHub-Login: charludo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pr/protoc-gen-go-ttrpc/package.nix b/pkgs/by-name/pr/protoc-gen-go-ttrpc/package.nix
> @@ -0,0 +1,42 @@
> [...]
> +    owner = "containerd";
> +    repo = "ttrpc";
> +    tag = "v${version}";
> +    hash = "sha256-oQamR59cQrcuw9tervKrf+2vYnweRRNgST8GObFNjTk=";
> +  };
> +
> +  proxyVendor = true;
> +  vendorHash = "";

I guess I need to *paste* as well as copy 🤦🏼‍♀️
