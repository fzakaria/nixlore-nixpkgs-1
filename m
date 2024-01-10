From: "Janik-Haag" <Janik-Haag@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add kplex v1.4
Date: Wed, 10 Jan 2024 18:46:35 +0000
Message-ID: <280084.rc1447790411@nixpkgs.nixlore.dev>
In-Reply-To: <280084.r1813882316@nixpkgs.nixlore.dev>
References: <280084@nixpkgs.nixlore.dev> <280084.r1813882316@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/280084#discussion_r1447790411
X-GitHub-Login: Janik-Haag
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/kplex/default.nix b/pkgs/applications/misc/kplex/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +    cp kplex $out/bin
> +  '';
> +
> +  meta = with lib; {
> +    description = "A multiplexer for various nmea 0183 interfaces";
> +    homepage = "https://www.stripydog.com/kplex/";
> +    license = licenses.gpl3;
> +    maintainers = with maintainers; [mabster314];

```suggestion
    maintainers = with maintainers; [ mabster314 ];
```
just a small formatting nit.
