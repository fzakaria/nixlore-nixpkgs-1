From: "iamanaws" <iamanaws@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] wahjam: init at 1.3.1-unstable-2023-05-30
Date: Sat, 12 Jul 2025 20:52:06 +0000
Message-ID: <424674.rc2202913777@nixpkgs.nixlore.dev>
In-Reply-To: <424674.r3013524655@nixpkgs.nixlore.dev>
References: <424674@nixpkgs.nixlore.dev> <424674.r3013524655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424674#discussion_r2202913777
X-GitHub-Login: iamanaws
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/wahjam/default.nix b/pkgs/applications/audio/wahjam/default.nix
> @@ -0,0 +1,57 @@
> [...]
> +  meta = with lib; {
> +    description = "Software for musicians to play together over the internet";
> +    mainProgram = "wahjam";
> +    homepage = "http://wahjam.org";
> +    license = licenses.gpl2;
> +    platforms = platforms.linux;
> +    maintainers = with maintainers; [ caseyavila ];
> +  };

[wahjam.org/](http://wahjam.org/) redirects to github anyway

```suggestion
  meta = {
    description = "Software for musicians to play together over the internet";
    mainProgram = "wahjam";
    homepage = "https://github.com/wahjam/wahjam";
    license = lib.licenses.gpl2;
    platforms = lib.platforms.linux;
    maintainers = with lib.maintainers; [ caseyavila ];
  };
```
