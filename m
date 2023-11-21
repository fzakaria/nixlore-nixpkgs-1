From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] influxdb: 1.10.0 -> 1.10.5; fix build
Date: Tue, 21 Nov 2023 07:51:19 +0000
Message-ID: <268869.rc1400149400@nixpkgs.nixlore.dev>
In-Reply-To: <268869.patch.293382ef8a25@nixpkgs.nixlore.dev>
References: <268869@nixpkgs.nixlore.dev> <268869.patch.293382ef8a25@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268869#discussion_r1400149400
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/nosql/influxdb/default.nix b/pkgs/servers/nosql/influxdb/default.nix
> @@ -11,20 +11,21 @@ let
> [...]
> -        sha256 = "sha256-Fb4CuH9ZvrPha249dmLLI8MqSNQRKqKPxPbw2pjqwfY=";
> +        hash = "sha256-BDBmGKsC2RWMyObDm7dPwFq/3cVIdBKF8ZVaCL+uftw=";
> +        includes = [ "flux/src/lib.rs" ];
>        })
>      ];
>      sourceRoot = "${src.name}/libflux";
> -    cargoSha256 = "sha256-kYiZ5ZRiFHRf1RQeeUGjIhnEkTvhNSZ0t4tidpRIDyk=";
> +    cargoSha256 = "sha256-925U9weBOvMuyApsTOjtQxik3nqT2UpK+DPM64opc7c=";

```suggestion
    cargoHash = "sha256-925U9weBOvMuyApsTOjtQxik3nqT2UpK+DPM64opc7c=";
```
