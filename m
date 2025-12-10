From: "AiyionPrime" <AiyionPrime@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ykush: init at 1.3.0
Date: Wed, 10 Dec 2025 17:49:20 +0000
Message-ID: <305150.rc2607649756@nixpkgs.nixlore.dev>
In-Reply-To: <305150.rc1606198748@nixpkgs.nixlore.dev>
References: <305150@nixpkgs.nixlore.dev> <305150.rc1606198748@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305150#discussion_r2607649756
X-GitHub-Login: AiyionPrime
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/yk/ykush/package.nix b/pkgs/by-name/yk/ykush/package.nix
> @@ -0,0 +1,50 @@
> [...]
> +    longDescription = ''
> +      contols the features of YepKit USB hubs, allowing one to arbitrarily
> +      turn ports on and off and otherwise control the hub.
> +    '';
> +    homepage = "https://github.com/Yepkit/ykush";
> +    license = lib.licenses.asl20;
> +    maintainers = with lib.maintainers; [ ktemkin ];
> +    mainProgram = "ykushcmd";

resolved in https://github.com/NixOS/nixpkgs/commit/6ba9011410f5f22c49ddd82304939e4d7af22c05 in https://github.com/NixOS/nixpkgs/pull/469647

https://github.com/NixOS/nixpkgs/pull/469647/files#diff-e089a30b2f6df2cb181eea2621aba8ec323735c8bf851166f0558653486e24e0R50
