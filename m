From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] bt-migrate: init at 0-unstable-2023-08-17
Date: Mon, 25 Mar 2024 14:37:46 +0000
Message-ID: <293588.rc1537702360@nixpkgs.nixlore.dev>
In-Reply-To: <293588.patch.914d4dd262cd@nixpkgs.nixlore.dev>
References: <293588@nixpkgs.nixlore.dev> <293588.patch.914d4dd262cd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293588#discussion_r1537702360
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/di/digestpp/package.nix b/pkgs/by-name/di/digestpp/package.nix
> @@ -0,0 +1,31 @@
> [...]
> +    runHook postInstall
> +  '';
> +
> +  meta = with lib; {
> +    description = "C++11 header-only message digest library";
> +    homepage = "https://github.com/kerukuro/digestpp";
> +    license = licenses.unlicense;
> +    maintainers = with maintainers; [ ambroisie ];

meta.platforms
