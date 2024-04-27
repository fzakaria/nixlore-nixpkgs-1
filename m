From: "xzfc" <xzfc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/29] Request to Added temp-throttle package
Date: Sat, 27 Apr 2024 15:44:54 +0000
Message-ID: <307074.rc1581849481@nixpkgs.nixlore.dev>
In-Reply-To: <307074.patch.2f70fa29413c@nixpkgs.nixlore.dev>
References: <307074@nixpkgs.nixlore.dev> <307074.patch.2f70fa29413c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307074#discussion_r1581849481
X-GitHub-Login: xzfc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/te/temp-throttle/package.nix b/pkgs/by-name/te/temp-throttle/package.nix
> @@ -0,0 +1,30 @@
> [...]
> +    rev = "v${version}";
> +    sha256 = "sha256-dprVBzjLbytCb6eo656XWjF0klMy3zej7FCI9fUYAmg=";
> +  };
> +  meta = with lib; {
> +    homepage = "https://github.com/Sepero/temp-throttle";
> +    description = "Linux shell script for throttling system CPU frequency based on a desired maximum temperature";
> +    mainProgram = "temp-throttle";
> +    license = licenses.gpl2;

Warning from `nixpkgs-hammer`:

> warning: unclear-gpl
> `gpl2` is a deprecated license, please check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.
> See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md
