From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] protoc-gen-rust-grpc: init at 0.8.3
Date: Mon, 18 Dec 2023 21:35:20 +0000
Message-ID: <270708.rc1430669858@nixpkgs.nixlore.dev>
In-Reply-To: <270708.patch.c597e0268738@nixpkgs.nixlore.dev>
References: <270708@nixpkgs.nixlore.dev> <270708.patch.c597e0268738@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270708#discussion_r1430669858
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pr/protoc-gen-rust-grpc/package.nix b/pkgs/by-name/pr/protoc-gen-rust-grpc/package.nix
> @@ -0,0 +1,21 @@
> [...]
> +
> +  src = fetchCrate {
> +    pname = "grpc-compiler";
> +    inherit version;
> +    sha256 = "sha256-gt+Qa68N5EkqhCAvU2ISvVPT9vYPXMySad4DCyTVHkQ=";
> +  };
> +
> +  cargoSha256 = "sha256-08xEPc1GaRIYLbIlSRpfBvSQcs16vduJ7v/NDg7Awfs=";

```suggestion
  cargoHash = "sha256-08xEPc1GaRIYLbIlSRpfBvSQcs16vduJ7v/NDg7Awfs=";
```
