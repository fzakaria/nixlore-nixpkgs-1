From: "katexochen" <katexochen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] protoc-gen-go-ttrpc: init at 1.2.7
Date: Mon, 23 Jun 2025 12:04:12 +0000
Message-ID: <419234.rc2161455423@nixpkgs.nixlore.dev>
In-Reply-To: <419234.patch.dbe30c8bc117@nixpkgs.nixlore.dev>
References: <419234@nixpkgs.nixlore.dev> <419234.patch.dbe30c8bc117@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419234#discussion_r2161455423
X-GitHub-Login: katexochen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pr/protoc-gen-go-ttrpc/package.nix b/pkgs/by-name/pr/protoc-gen-go-ttrpc/package.nix
> @@ -0,0 +1,37 @@
> [...]
> +    "-w"
> +  ];
> +
> +  meta = {
> +    description = "GRPC for low-memory environments";
> +    homepage = "https://github.com/containerd/ttrpc";
> +    license = lib.licenses.asl20;
> +    maintainers = with lib.maintainers; [ charludo ];

```suggestion
    maintainers = with lib.maintainers; [ charludo ];
    mainProgram = "protoc-gen-go-ttrpc";
```
