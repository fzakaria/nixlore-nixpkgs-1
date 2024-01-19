From: "D3vil0p3r" <D3vil0p3r@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] htb-toolkit: init at unstable-2024-01-17
Date: Fri, 19 Jan 2024 18:31:30 +0000
Message-ID: <281650.rc1459517499@nixpkgs.nixlore.dev>
In-Reply-To: <281650.rc1459494699@nixpkgs.nixlore.dev>
References: <281650@nixpkgs.nixlore.dev> <281650.rc1459494699@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281650#discussion_r1459517499
X-GitHub-Login: D3vil0p3r
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ht/htb-toolkit/package.nix b/pkgs/by-name/ht/htb-toolkit/package.nix
> @@ -0,0 +1,85 @@
> [...]
> +      --replace "arg(\"killall\")" "arg(\"${killall}/bin/killall\")"
> +    cat src/vpn.rs
> +  '';
> +
> +  meta = with lib; {
> +    description = "Play Hack The Box directly on your system";
> +    homepage = "https://github.com/D3vil0p3r/htb-toolkit";
> +    license = licenses.gpl3Plus;

It should be `gpl3Plus`:
```
This program is free software: you can redistribute it and/or modify
it under the terms of the GNU General Public License as published by
the Free Software Foundation, either version 3 of the License, or
(at your option) any later version.
```
