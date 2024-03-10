From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xephem: init at 4.2.0
Date: Sun, 10 Mar 2024 07:01:21 +0000
Message-ID: <294622.rc1518736240@nixpkgs.nixlore.dev>
In-Reply-To: <294622@nixpkgs.nixlore.dev>
References: <294622@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294622#discussion_r1518736240
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/astronomy/xephem/default.nix b/pkgs/applications/science/astronomy/xephem/default.nix
> @@ -0,0 +1,68 @@
> [...]
> +    })
> +  ];
> +
> +  meta = with lib; {
> +    description = "The Serious Interactive Astronomical Software Ephemeris";
> +    mainProgram = "xephem";
> +    homepage = "https://xephem.github.io/XEphem/Site/xephem.html";
> +    license = lib.licenses.mit;

```suggestion
    license = licenses.mit;
```
