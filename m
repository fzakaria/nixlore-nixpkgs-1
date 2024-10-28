From: "paparodeo" <paparodeo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.grpcio: fix src hash
Date: Mon, 28 Oct 2024 09:44:11 +0000
Message-ID: <351693.rc1818726280@nixpkgs.nixlore.dev>
In-Reply-To: <351693.rc1818718984@nixpkgs.nixlore.dev>
References: <351693@nixpkgs.nixlore.dev> <351693.rc1818718984@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351693#discussion_r1818726280
X-GitHub-Login: paparodeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/grpcio/default.nix b/pkgs/development/python-modules/grpcio/default.nix
> @@ -5,7 +5,6 @@
>    c-ares,
>    cython,
>    fetchPypi,
> -  grpc,

ahh -- missed the top-level/python-modules.nix

```
     grpcioTF = self.grpcio.override {
        protobuf = protobufTF;
        grpc = grpcTF;
      };
```

https://github.com/NixOS/nixpkgs/pull/351846
