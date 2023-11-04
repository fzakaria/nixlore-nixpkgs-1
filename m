From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] neoss: init at 1.1.8
Date: Sat, 04 Nov 2023 05:24:40 +0000
Message-ID: <265373.rc1382337022@nixpkgs.nixlore.dev>
In-Reply-To: <265373.patch.e98a760da585@nixpkgs.nixlore.dev>
References: <265373@nixpkgs.nixlore.dev> <265373.patch.e98a760da585@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265373#discussion_r1382337022
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ne/neoss/package.nix b/pkgs/by-name/ne/neoss/package.nix
> @@ -0,0 +1,25 @@
> [...]
> +
> +  npmDepsHash = "sha256-jmFhkV80D8SQcC3pRWg2FfQ0v3ur/gChAELpa66KpL8=";
> +
> +  meta = with lib; {
> +    description = "User-friendly and detailed socket statistics with a Terminal UI";
> +    homepage = "https://github.com/PabloLec/neoss";
> +    license = licenses.bsd3;
> +    maintainers = with maintainers; [ snowflake ];

Please set `meta.mainProgram`
