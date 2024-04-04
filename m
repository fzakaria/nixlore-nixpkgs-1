From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ternimal: init at 0.1.0-unstable-2017-12-31
Date: Thu, 04 Apr 2024 01:46:26 +0000
Message-ID: <301145.rc1550758321@nixpkgs.nixlore.dev>
In-Reply-To: <301145.patch.6ef0689a2d2f@nixpkgs.nixlore.dev>
References: <301145@nixpkgs.nixlore.dev> <301145.patch.6ef0689a2d2f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301145#discussion_r1550758321
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/te/ternimal/package.nix b/pkgs/by-name/te/ternimal/package.nix
> @@ -0,0 +1,43 @@
> [...]
> +
> +    mkdir -p $out/bin
> +    cp ternimal $out/bin
> +
> +    runHook postInstall
> +  '';
> +
> +  meta = {

sorry for adhoc feedback, i should have spotted it earlier

`mainProgram` should be set 

https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#meta-attributes
