From: "D3vil0p3r" <D3vil0p3r@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mimikatz: init at 2.2.0-20220919
Date: Sat, 10 Feb 2024 16:29:31 +0000
Message-ID: <287796.rc1485190753@nixpkgs.nixlore.dev>
In-Reply-To: <287796.rc1485187446@nixpkgs.nixlore.dev>
References: <287796@nixpkgs.nixlore.dev> <287796.rc1485187446@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287796#discussion_r1485190753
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

Mimikatz should be used only by InfoSec professional, so, what I suggest is to remove `mainProgram` because no useful in this context, but I would still keep it as `all` as explained above. Look also `powersploit` package that has the same principle.
