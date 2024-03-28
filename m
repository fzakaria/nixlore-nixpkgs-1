From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ida-free: init at `8.4.240320`
Date: Thu, 28 Mar 2024 15:28:32 +0000
Message-ID: <299777.rc1543173858@nixpkgs.nixlore.dev>
In-Reply-To: <299777.patch.559ba6bb59b4@nixpkgs.nixlore.dev>
References: <299777@nixpkgs.nixlore.dev> <299777.patch.559ba6bb59b4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299777#discussion_r1543173858
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/id/ida-free/package.nix b/pkgs/by-name/id/ida-free/package.nix
> @@ -0,0 +1,128 @@
> [...]
> +
> +  meta = with lib; {
> +    description = "Freeware version of the world's smartest and most feature-full disassembler";
> +    homepage = "https://hex-rays.com/ida-free/";
> +    license = licenses.unfree;
> +    mainProgram = "ida64";
> +    maintainers = with maintainers; [ msanft ];
> +    platforms = [ "x86_64-linux" "x86_64-darwin" "aarch64-darwin" ];

The `installPhase` seems rather Linux-only, I don't think there's any Darwin support here.
