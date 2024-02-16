From: "raspher" <raspher@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] spoof: init at 2.0.4
Date: Fri, 16 Feb 2024 00:44:36 +0000
Message-ID: <285855.rc1491832118@nixpkgs.nixlore.dev>
In-Reply-To: <285855.rc1481221663@nixpkgs.nixlore.dev>
References: <285855@nixpkgs.nixlore.dev> <285855.rc1481221663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285855#discussion_r1491832118
X-GitHub-Login: raspher
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sp/spoof/package.nix b/pkgs/by-name/sp/spoof/package.nix
> @@ -0,0 +1,35 @@
> [...]
> +  dontNpmBuild = true;
> +
> +  meta = {
> +    description = "Easily spoof your MAC address in OS X & Linux";
> +    homepage = "https://github.com/feross/spoof";
> +    license = lib.licenses.mit;
> +    mainProgram = "spoof";
> +    maintainers = with lib.maintainers; [ ];

@modderme123 do you want to maintain this package?
