From: "stepbrobd" <stepbrobd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] itsycal: init at 0.15.3
Date: Tue, 26 Mar 2024 23:39:26 +0000
Message-ID: <299294.rc1540238073@nixpkgs.nixlore.dev>
In-Reply-To: <299294.rc1540233728@nixpkgs.nixlore.dev>
References: <299294@nixpkgs.nixlore.dev> <299294.rc1540233728@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299294#discussion_r1540238073
X-GitHub-Login: stepbrobd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/darwin/itsycal/default.nix b/pkgs/os-specific/darwin/itsycal/default.nix
> @@ -0,0 +1,33 @@
> [...]
> +    runHook postInstall
> +  '';
> +
> +  meta = {
> +    description = "Itsycal is a tiny menu bar calendar";
> +    homepage = "https://www.mowglii.com/itsycal/";
> +    license = lib.licenses.mit;
> +    maintainers = with lib.maintainers; [ DontEatOreo ];

Ah, nice! I guess we would need a new PR to have the package introduced in #299032 to reference the correct maintainer (correct casing), and backport it
