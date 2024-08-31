From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] splash: init at 3.10.3
Date: Sat, 31 Aug 2024 21:23:35 +0000
Message-ID: <336295.rc1739921660@nixpkgs.nixlore.dev>
In-Reply-To: <336295.rc1739588340@nixpkgs.nixlore.dev>
References: <336295@nixpkgs.nixlore.dev> <336295.rc1739588340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336295#discussion_r1739921660
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gi/giza/package.nix b/pkgs/by-name/gi/giza/package.nix
> @@ -0,0 +1,42 @@
> [...]
> +
> +  buildInputs = [
> +    cairo
> +    freetype
> +  ];
> +
> +  meta = {
> +    description = "A scientific plotting library for C/Fortran";

> looks like the guidelines say to [not use articles](https://github.com/NixOS/nixpkgs/blob/0abfc619bcb605299a0f3f01c1887bb65db61a6b/pkgs/README.md?plain=1#L376).

I learned something new today, thanks!
