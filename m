From: "cafkafk" <cafkafk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kafka-cmak: init at 3.0.0.6
Date: Tue, 16 Apr 2024 05:33:32 +0000
Message-ID: <301475.rc1566729255@nixpkgs.nixlore.dev>
In-Reply-To: <301475.rc1566712082@nixpkgs.nixlore.dev>
References: <301475@nixpkgs.nixlore.dev> <301475.rc1566712082@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301475#discussion_r1566729255
X-GitHub-Login: cafkafk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ka/kafka-cmak/package.nix b/pkgs/by-name/ka/kafka-cmak/package.nix
> @@ -0,0 +1,44 @@
> [...]
> +    makeWrapper
> +    jdk
> +  ];
> +
> +  installPhase = ''
> +    mkdir -p $out/bin
> +    mv ./* $out
> +    wrapProgram $out/bin/cmak \

Ohh right, I probably should start to default to using `makeBinaryWrapper` anyways >_>
