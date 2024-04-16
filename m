From: "cafkafk" <cafkafk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kafka-cmak: init at 3.0.0.6
Date: Tue, 16 Apr 2024 05:22:59 +0000
Message-ID: <301475.rc1566722103@nixpkgs.nixlore.dev>
In-Reply-To: <301475.rc1566711652@nixpkgs.nixlore.dev>
References: <301475@nixpkgs.nixlore.dev> <301475.rc1566711652@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301475#discussion_r1566722103
X-GitHub-Login: cafkafk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ka/kafka-cmak/package.nix b/pkgs/by-name/ka/kafka-cmak/package.nix
> @@ -0,0 +1,44 @@
> [...]
> +  buildInputs = [
> +    gawk
> +    unzip
> +    makeWrapper
> +    jdk
> +  ];
> +
> +  installPhase = ''

Ohh right, I'll fix this :+1:
