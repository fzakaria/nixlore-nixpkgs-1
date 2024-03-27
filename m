From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] flye: init at 2.9.3
Date: Wed, 27 Mar 2024 09:34:05 +0000
Message-ID: <299431.rc1540750435@nixpkgs.nixlore.dev>
In-Reply-To: <299431.patch.a238397911a7@nixpkgs.nixlore.dev>
References: <299431@nixpkgs.nixlore.dev> <299431.patch.a238397911a7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299431#discussion_r1540750435
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fl/flye/package.nix b/pkgs/by-name/fl/flye/package.nix
> @@ -0,0 +1,47 @@
> [...]
> +      --replace-fail "[\"flye" "[\"$out/bin/flye"
> +  '';
> +
> +  meta = with lib; {
> +    description = "De novo assembler for single molecule sequencing reads using repeat graphs";
> +    homepage = "https://github.com/fenderglass/Flye";
> +    license = licenses.bsd3;
> +    platforms = platforms.unix ++ platforms.darwin;

platforms.unix already contains darwin
