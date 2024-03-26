From: "4evy" <4evy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] itsycal: init at 0.15.3
Date: Tue, 26 Mar 2024 23:36:41 +0000
Message-ID: <299294.rc1540236512@nixpkgs.nixlore.dev>
In-Reply-To: <299294.rc1540233728@nixpkgs.nixlore.dev>
References: <299294@nixpkgs.nixlore.dev> <299294.rc1540233728@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299294#discussion_r1540236512
X-GitHub-Login: 4evy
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

I'm already there https://github.com/NixOS/nixpkgs/blob/aa1257d0d3751e2c65cc512382bdc1af1fd85c5c/maintainers/maintainer-list.nix#L5119-L5126

I guess it was a bit stupid of me, but didn't realize it was case-sensitive
