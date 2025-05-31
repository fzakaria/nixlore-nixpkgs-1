From: "AlexNabokikh" <AlexNabokikh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] tfsort: init at 0.6.0
Date: Sat, 31 May 2025 11:07:58 +0000
Message-ID: <412346.rc2117712408@nixpkgs.nixlore.dev>
In-Reply-To: <412346.rc2116024244@nixpkgs.nixlore.dev>
References: <412346@nixpkgs.nixlore.dev> <412346.rc2116024244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412346#discussion_r2117712408
X-GitHub-Login: AlexNabokikh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tf/tfsort/package.nix b/pkgs/by-name/tf/tfsort/package.nix
> @@ -0,0 +1,37 @@
> [...]
> +    homepage = "https://github.com/AlexNabokikh/tfsort";
> +    changelog = "https://github.com/AlexNabokikh/tfsort/releases/tag/v${version}";
> +    license = licenses.asl20;
> +    maintainers = with maintainers; [
> +      alexnabokikh
> +    ];
> +    platforms = platforms.all;
> +  };

added
