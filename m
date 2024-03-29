From: "msanft" <msanft@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ida-free: init at `8.4.240320`
Date: Fri, 29 Mar 2024 11:48:51 +0000
Message-ID: <299777.rc1544412029@nixpkgs.nixlore.dev>
In-Reply-To: <299777.rc1543173858@nixpkgs.nixlore.dev>
References: <299777@nixpkgs.nixlore.dev> <299777.rc1543173858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299777#discussion_r1544412029
X-GitHub-Login: msanft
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

Yes. Thanks for the heads-up here. I'll implement the MacOS installation once I get my hands on a machine, but probably not in this PR.
