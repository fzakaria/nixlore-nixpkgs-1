From: "D3vil0p3r" <D3vil0p3r@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mimikatz: init at 2.2.0-20220919
Date: Sat, 10 Feb 2024 18:07:03 +0000
Message-ID: <287796.rc1485210265@nixpkgs.nixlore.dev>
In-Reply-To: <287796.rc1485159384@nixpkgs.nixlore.dev>
References: <287796@nixpkgs.nixlore.dev> <287796.rc1485159384@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287796#discussion_r1485210265
X-GitHub-Login: D3vil0p3r
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mi/mimikatz/package.nix b/pkgs/by-name/mi/mimikatz/package.nix
> @@ -0,0 +1,32 @@
> [...]
> +  installPhase = ''
> +    runHook preInstall
> +    mkdir -p $out/share/mimikatz
> +    cp -a * $out/share/mimikatz
> +    runHook postInstall
> +  '';
> +
> +  meta = {

We will remove `mainProgram` because not applicable in this context. Read the comments below for additional info.
