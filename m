From: "Tochiaha" <Tochiaha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rainbowcrack: init at 1.8
Date: Mon, 01 Apr 2024 07:32:45 +0000
Message-ID: <288895.rc1546051917@nixpkgs.nixlore.dev>
In-Reply-To: <288895.rc1546015460@nixpkgs.nixlore.dev>
References: <288895@nixpkgs.nixlore.dev> <288895.rc1546015460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288895#discussion_r1546051917
X-GitHub-Login: Tochiaha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ra/rainbowcrack/package.nix b/pkgs/by-name/ra/rainbowcrack/package.nix
> @@ -0,0 +1,37 @@
> [...]
> +    mkdir -p $out/{bin,share/rainbowcrack}
> +    cp -R *.txt $out/share/rainbowcrack
> +    cp -R rt* rcrack $out/bin
> +    chmod +x $out/bin/*
> +    runHook postinstall
> +  '';
> +
> +  meta = with lib; {

I checked other Distro like Kali and Debian and the license is unset but like advised i will also reach out to upstream developers for clarification.
