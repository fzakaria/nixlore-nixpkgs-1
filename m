From: "cbrewster" <cbrewster@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hermitcli: init at 0.28.2
Date: Fri, 09 Feb 2024 00:43:24 +0000
Message-ID: <287322.rc1483742666@nixpkgs.nixlore.dev>
In-Reply-To: <287322.rc1483735656@nixpkgs.nixlore.dev>
References: <287322@nixpkgs.nixlore.dev> <287322.rc1483735656@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287322#discussion_r1483742666
X-GitHub-Login: cbrewster
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/he/hermitcli/package.nix b/pkgs/by-name/he/hermitcli/package.nix
> @@ -0,0 +1,34 @@
> [...]
> +  ];
> +
> +  meta = with lib; {
> +    homepage = "https://cashapp.github.io/hermit";
> +    description = "Hermit manages isolated, self-bootstrapping sets of tools in software projects.";
> +    license = licenses.asl20;
> +    maintainers = with maintainers; [ cbrewster ];
> +    platforms = platforms.all;

I see many Go packages don't set platforms at all, is that a reasonable default here?
