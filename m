From: "donovanglover" <donovanglover@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gensort: init at 1.5
Date: Sun, 25 Aug 2024 17:55:36 +0000
Message-ID: <333774.rc1730403628@nixpkgs.nixlore.dev>
In-Reply-To: <333774.rc1717341682@nixpkgs.nixlore.dev>
References: <333774@nixpkgs.nixlore.dev> <333774.rc1717341682@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333774#discussion_r1730403628
X-GitHub-Login: donovanglover
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ge/gensort/package.nix b/pkgs/by-name/ge/gensort/package.nix
> @@ -0,0 +1,57 @@
> [...]
> +    runHook preUnpack
> +    tar xvf $src
> +    runHook postUnpack
> +  '';
> +
> +  nativeBuildInputs = [
> +    pkgs.gcc
> +    pkgs.zlib

Noticed the confused emoji here. Just wanted to clarify that this suggestion applies to lists where every element in the list comes from the same attribute.
