From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/synapse: implement more advanced integration test
Date: Sun, 14 Jun 2026 19:15:11 +0000
Message-ID: <400845.rc3410082946@nixpkgs.nixlore.dev>
In-Reply-To: <400845.patch.fa813ababda0@nixpkgs.nixlore.dev>
References: <400845@nixpkgs.nixlore.dev> <400845.patch.fa813ababda0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400845#discussion_r3410082946
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ru/rust-federation-tester/package.nix b/pkgs/by-name/ru/rust-federation-tester/package.nix
> @@ -0,0 +1,85 @@
> [...]
> +  ];
> +
> +  passthru.tests = {
> +    inherit (nixosTests) matrix-synapse;
> +  };
> +
> +  meta = {
> +    description = "A Matrix-Federation-Tester in Rust";

```suggestion
    description = "Matrix-Federation-Tester in Rust";
```
