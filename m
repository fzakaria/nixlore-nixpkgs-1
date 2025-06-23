From: "katexochen" <katexochen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] protoc-gen-go-ttrpc: init at 1.2.7
Date: Mon, 23 Jun 2025 11:49:56 +0000
Message-ID: <419234.rc2161429634@nixpkgs.nixlore.dev>
In-Reply-To: <419234.patch.dbe30c8bc117@nixpkgs.nixlore.dev>
References: <419234@nixpkgs.nixlore.dev> <419234.patch.dbe30c8bc117@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419234#discussion_r2161429634
X-GitHub-Login: katexochen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pr/protoc-gen-go-ttrpc/package.nix b/pkgs/by-name/pr/protoc-gen-go-ttrpc/package.nix
> @@ -0,0 +1,37 @@
> [...]
> +  subPackages = [
> +    "cmd/protoc-gen-go-ttrpc"
> +    "cmd/protoc-gen-gogottrpc"
> +  ];
> +
> +  ldflags = [
> +    "-s"
> +    "-w"

```suggestion
```

implied by -s
