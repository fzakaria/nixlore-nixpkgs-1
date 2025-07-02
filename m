From: "ccicnce113424" <ccicnce113424@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] splayer: init at 3.0.0-beta.1
Date: Wed, 02 Jul 2025 18:54:43 +0000
Message-ID: <420058.rc2180773690@nixpkgs.nixlore.dev>
In-Reply-To: <420058.patch.6bff9c905f17@nixpkgs.nixlore.dev>
References: <420058@nixpkgs.nixlore.dev> <420058.patch.6bff9c905f17@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420058#discussion_r2180773690
X-GitHub-Login: ccicnce113424
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sp/splayer/package.nix b/pkgs/by-name/sp/splayer/package.nix
> @@ -0,0 +1,104 @@
> [...]
> +        -c.electronDist=${electron.dist} \
> +        -c.electronVersion=${electron.version}
> +  '';
> +
> +  installPhase = ''
> +    runHook preInstall
> +
> +    mkdir -p "$out/share/lib/splayer"

https://github.com/search?q=repo%3ANixOS%2Fnixpkgs%20%24out%2Fshare%2Flib&type=code
😂
