From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.ipv8-rust-tunnels: init at 0.1.18
Date: Fri, 22 Nov 2024 11:05:59 +0000
Message-ID: <306832.rc1853742625@nixpkgs.nixlore.dev>
In-Reply-To: <306832.patch.882379eb94f7@nixpkgs.nixlore.dev>
References: <306832@nixpkgs.nixlore.dev> <306832.patch.882379eb94f7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306832#discussion_r1853742625
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/ipv8-rust-tunnels/default.nix b/pkgs/development/python-modules/ipv8-rust-tunnels/default.nix
> @@ -0,0 +1,47 @@
> [...]
> +  ];
> +
> +  buildInputs = lib.optionals stdenv.isDarwin [ libiconv ];
> +
> +  pythonImportsCheck = [ "ipv8_rust_tunnels" "ipv8_rust_tunnels.rust_endpoint" ];
> +
> +  meta = with lib; {
> +    description = "Rust implemntation of IPv8 TunnelCommunity enhancements, the anonymization layer used by IPv8 and Tribler.";

```suggestion
    description = "Rust implementation of IPv8 TunnelCommunity enhancements, the anonymization layer used by IPv8 and Tribler";
```
