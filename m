From: "kachick" <kachick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] shaperglot-cli: init at 0-unstable-2025-05-27
Date: Mon, 09 Jun 2025 15:50:00 +0000
Message-ID: <411617.rc2135979601@nixpkgs.nixlore.dev>
In-Reply-To: <411617.rc2135885849@nixpkgs.nixlore.dev>
References: <411617@nixpkgs.nixlore.dev> <411617.rc2135885849@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411617#discussion_r2135979601
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sh/shaperglot-cli/package.nix b/pkgs/by-name/sh/shaperglot-cli/package.nix
> @@ -0,0 +1,64 @@
> [...]
> +    ];
> +  };
> +
> +  meta = with lib; {
> +    description = "Test font files for language support";
> +    homepage = "https://github.com/googlefonts/shaperglot";
> +    license = licenses.asl20;
> +    maintainers = with maintainers; [

Oops, my bad. 🙇‍♂️ 

Fixed in https://github.com/NixOS/nixpkgs/pull/411617/commits/73052f6867b4d3be871f1028644a9760fba86f8c
