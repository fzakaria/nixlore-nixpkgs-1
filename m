From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] marcel: init at 0.22.2
Date: Tue, 14 Nov 2023 15:31:47 +0000
Message-ID: <267461.rc1392789689@nixpkgs.nixlore.dev>
In-Reply-To: <267461.r1730032574@nixpkgs.nixlore.dev>
References: <267461@nixpkgs.nixlore.dev> <267461.r1730032574@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267461#discussion_r1392789689
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/shells/marcel/default.nix b/pkgs/shells/marcel/default.nix
> @@ -0,0 +1,51 @@
> [...]
> +    --prefix PYTHONPATH : $out/${python3.sitePackages}
> +    mv $out/bin/marcel-start $out/bin/marcel
> +  '';
> +
> +  meta = with lib; {
> +    description = "A modern shell";
> +    homepage = "https://github.com/geophile/marcel";
> +    license = licenses.gpl3;

please use gpl3Only or gpl3Plus, this identifier is deprecated
