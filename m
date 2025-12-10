From: "AiyionPrime" <AiyionPrime@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ykush: init at 1.3.0
Date: Wed, 10 Dec 2025 17:49:14 +0000
Message-ID: <305150.rc2607649430@nixpkgs.nixlore.dev>
In-Reply-To: <305150.rc1606197954@nixpkgs.nixlore.dev>
References: <305150@nixpkgs.nixlore.dev> <305150.rc1606197954@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305150#discussion_r2607649430
X-GitHub-Login: AiyionPrime
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/yk/ykush/package.nix b/pkgs/by-name/yk/ykush/package.nix
> @@ -0,0 +1,50 @@
> [...]
> +    # We can't run any actual tests without hardware, but we can at least check the binary.
> +    run-only = runCommand "${final.pname}-test" ''
> +      ${final}/bin/ykushcmd -h | grep YKUSHCMD
> +    '';
> +  };
> +
> +  meta = {
> +    description = "Control utility for YepKit USB hubs.";

resolved in 6ba9011410f5f22c49ddd82304939e4d7af22c05 in #469647

https://github.com/NixOS/nixpkgs/pull/469647/files#diff-e089a30b2f6df2cb181eea2621aba8ec323735c8bf851166f0558653486e24e0R38
