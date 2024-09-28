From: "NotAShelf" <NotAShelf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] agbcc: init at 0-unstable-2023-09-03
Date: Sat, 28 Sep 2024 01:01:03 +0000
Message-ID: <344982.rc1779327424@nixpkgs.nixlore.dev>
In-Reply-To: <344982.patch.74cd96e25907@nixpkgs.nixlore.dev>
References: <344982@nixpkgs.nixlore.dev> <344982.patch.74cd96e25907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344982#discussion_r1779327424
X-GitHub-Login: NotAShelf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ag/agbcc/package.nix b/pkgs/by-name/ag/agbcc/package.nix
> @@ -0,0 +1,87 @@
> [...]
> +  '';
> +
> +  installPhase = ''
> +    runHook preInstall
> +
> +    mkdir -p $out
> +
> +    mkdir -p $out/bin

`mkdir -p $out/bin` already implies `mkdir -p $out` with `-p`
