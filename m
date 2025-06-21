From: "jackrosenberg" <jackrosenberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fosrl-pangolin: init at 1.2.0
Date: Sat, 21 Jun 2025 07:40:46 +0000
Message-ID: <414976.rc2159950414@nixpkgs.nixlore.dev>
In-Reply-To: <414976.rc2159840448@nixpkgs.nixlore.dev>
References: <414976@nixpkgs.nixlore.dev> <414976.rc2159840448@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414976#discussion_r2159950414
X-GitHub-Login: jackrosenberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fo/fosrl-pangolin/package.nix b/pkgs/by-name/fo/fosrl-pangolin/package.nix
> @@ -0,0 +1,63 @@
> [...]
> +    patchShebangs .next/standalone/server.js
> +  '';
> +
> +  installPhase = ''
> +    runHook preInstall
> +    mkdir -p $out/
> +
> +    cp package.json $out/

apparently not, fixed :)
