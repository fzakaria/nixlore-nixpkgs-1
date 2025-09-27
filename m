From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] libkrun-efi: init at 1.15.1, krunkit: init at 1.0.0 (Supersedes #416870)
Date: Sat, 27 Sep 2025 08:48:49 +0000
Message-ID: <417062.rc2384000874@nixpkgs.nixlore.dev>
In-Reply-To: <417062.rc2366230355@nixpkgs.nixlore.dev>
References: <417062@nixpkgs.nixlore.dev> <417062.rc2366230355@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417062#discussion_r2384000874
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/kr/krunkit/package.nix b/pkgs/by-name/kr/krunkit/package.nix
> @@ -0,0 +1,61 @@
> [...]
> +  buildInputs = [
> +    libepoxy
> +    (libkrun-efi.override { inherit withGpu; })
> +  ];
> +
> +  makeFlags = [ "PREFIX=${placeholder "out"}" ];
> +
> +  dontStrip = true;

Can we have a comment then?
