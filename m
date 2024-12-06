From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] protoc-gen-go-hashpb: init at 0.3.1
Date: Fri, 06 Dec 2024 11:50:16 +0000
Message-ID: <331450.rc1873182887@nixpkgs.nixlore.dev>
In-Reply-To: <331450.patch.b64185b20e37@nixpkgs.nixlore.dev>
References: <331450@nixpkgs.nixlore.dev> <331450.patch.b64185b20e37@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331450#discussion_r1873182887
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pr/protoc-gen-go-hashpb/package.nix b/pkgs/by-name/pr/protoc-gen-go-hashpb/package.nix
> @@ -0,0 +1,35 @@
> [...]
> +    "-X"
> +    "github.com/cerbos/protoc-gen-go-hashpb/internal/generator.Version=${version}"
> +  ];
> +
> +  subPackages = [ "." ];
> +
> +  meta = {
> +    description = "A protobuf plugin to generate hash functions for messages";

```suggestion
    description = "Protobuf plugin to generate hash functions for messages";
```
