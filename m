From: "D3vil0p3r" <D3vil0p3r@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mimikatz: init at 2.2.0-20220919
Date: Sat, 10 Feb 2024 16:22:09 +0000
Message-ID: <287796.rc1485188323@nixpkgs.nixlore.dev>
In-Reply-To: <287796.rc1485187446@nixpkgs.nixlore.dev>
References: <287796@nixpkgs.nixlore.dev> <287796.rc1485187446@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287796#discussion_r1485188323
X-GitHub-Login: D3vil0p3r
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mi/mimikatz/package.nix b/pkgs/by-name/mi/mimikatz/package.nix
> @@ -0,0 +1,31 @@
> [...]
> +
> +  meta = {
> +    homepage = "https://github.com/gentilkiwi/mimikatz";
> +    description = "A little tool to play with Windows security";
> +    mainProgram = "mimikatz";
> +    license = with lib.licenses; [ cc-by-40 ];
> +    maintainers = with lib.maintainers; [ d3vil0p3r ];
> +    platforms = lib.platforms.all;

I prefer to leave as `all` because it is used for pentesting, so, if I have a pentesting OS Nix-based, I need to have these .exe files to infiltrate inside a Windows target machine. This is done mostly during pentesting or red teaming activities.
