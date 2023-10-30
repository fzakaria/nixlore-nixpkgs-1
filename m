From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dps8m: init at 3.0.1
Date: Mon, 30 Oct 2023 20:39:51 +0000
Message-ID: <264416.rc1376776032@nixpkgs.nixlore.dev>
In-Reply-To: <264416.patch.1760a2314da1@nixpkgs.nixlore.dev>
References: <264416@nixpkgs.nixlore.dev> <264416.patch.1760a2314da1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264416#discussion_r1376776032
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/dp/dps8m/package.nix b/pkgs/by-name/dp/dps8m/package.nix
> @@ -0,0 +1,47 @@
> [...]
> +  buildInputs = [
> +    libuv
> +  ];
> +
> +  meta = with lib; {
> +    description = "DPS8M: GE / Honeywell / Bull DPS‑8/M mainframe simulator";
> +    homepage = "https://gitlab.com/dps8m/dps8m";
> +    license = licenses.icu;

Shouldn't this also include the multics license?

https://gitlab.com/dps8m/dps8m/-/blob/master/LICENSE.md
