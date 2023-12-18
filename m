From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] protoc-gen-rust-grpc: init at 0.8.3
Date: Mon, 18 Dec 2023 21:44:59 +0000
Message-ID: <270708.rc1430677684@nixpkgs.nixlore.dev>
In-Reply-To: <270708.patch.c597e0268738@nixpkgs.nixlore.dev>
References: <270708@nixpkgs.nixlore.dev> <270708.patch.c597e0268738@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270708#discussion_r1430677684
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pr/protoc-gen-rust-grpc/package.nix b/pkgs/by-name/pr/protoc-gen-rust-grpc/package.nix
> @@ -0,0 +1,21 @@
> [...]
> +
> +  cargoSha256 = "sha256-08xEPc1GaRIYLbIlSRpfBvSQcs16vduJ7v/NDg7Awfs=";
> +
> +  meta = with lib; {
> +    description = "Protobuf plugin for generating Rust code for gRPC";
> +    homepage = "https://github.com/stepancheg/grpc-rust";
> +    license = licenses.mit;
> +    maintainers = with maintainers; [ lucperkins ];

```suggestion
    maintainers = with maintainers; [ lucperkins ];
    mainProgram = "protoc-gen-rust-grpc";
```
