From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Add multiple GPIO related packages by @joan2937
Date: Fri, 13 Jun 2025 07:00:07 +0000
Message-ID: <352308.rc2144338622@nixpkgs.nixlore.dev>
In-Reply-To: <352308.rc2143829283@nixpkgs.nixlore.dev>
References: <352308@nixpkgs.nixlore.dev> <352308.rc2143829283@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352308#discussion_r2144338622
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/lg/lgpio/package.nix b/pkgs/by-name/lg/lgpio/package.nix
> @@ -0,0 +1,71 @@
> [...]
> +    lgpioWithoutPython
> +  ];
> +
> +  makeFlags = [
> +    "prefix=$(out)"
> +  ];
> +
> +  meta = {

> changelog missing

Is a changelog mandatory? I think upstream doesn't maintain a dedicated file for this.
