From: "fidgetingbits" <fidgetingbits@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vermin: init a 1.6.0
Date: Tue, 26 Nov 2024 03:03:42 +0000
Message-ID: <356403.rc1857703757@nixpkgs.nixlore.dev>
In-Reply-To: <356403.rc1857321835@nixpkgs.nixlore.dev>
References: <356403@nixpkgs.nixlore.dev> <356403.rc1857321835@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356403#discussion_r1857703757
X-GitHub-Login: fidgetingbits
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ve/vermin/package.nix b/pkgs/by-name/ve/vermin/package.nix
> @@ -0,0 +1,37 @@
> [...]
> +  checkPhase = ''
> +    python runtests.py
> +  '';
> +
> +  meta = {
> +    homepage = "https://github.com/netromdk/vermin";
> +    changelog = "https://github.com/netromdk/vermin/releases/tag/v${version}";
> +    description = "Concurrently detect the minimum Python versions needed to run code.";

Fixed
