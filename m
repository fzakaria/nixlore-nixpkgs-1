From: "colemickens" <colemickens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lazyjj: init at 0.3.1
Date: Wed, 21 Aug 2024 15:52:46 +0000
Message-ID: <335980.rc1725337232@nixpkgs.nixlore.dev>
In-Reply-To: <335980.rc1725322169@nixpkgs.nixlore.dev>
References: <335980@nixpkgs.nixlore.dev> <335980.rc1725322169@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335980#discussion_r1725337232
X-GitHub-Login: colemickens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/la/lazyjj/package.nix b/pkgs/by-name/la/lazyjj/package.nix
> @@ -0,0 +1,49 @@
> [...]
> +  ];
> +
> +  passthru.tests.version = testers.testVersion { package = lazyjj; };
> +
> +  meta = with lib; {
> +    description = "TUI for Jujutsu/jj";
> +    homepage = "https://github.com/Cretezy/lazyjj";
> +    license = licenses.apache_2_0;

I should've double checked, no worries. Fixed, pushed.
