From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] multiqc: init at 1.26
Date: Sun, 26 Jan 2025 15:42:38 +0000
Message-ID: <372510.rc1929802929@nixpkgs.nixlore.dev>
In-Reply-To: <372510.patch.77d19d14b4a0@nixpkgs.nixlore.dev>
References: <372510@nixpkgs.nixlore.dev> <372510.patch.77d19d14b4a0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372510#discussion_r1929802929
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/spectra/default.nix b/pkgs/development/python-modules/spectra/default.nix
> @@ -0,0 +1,49 @@
> [...]
> +    pytestCheckHook
> +  ];
> +
> +  meta = with lib; {
> +    description = "Python library that makes color math, color scales, and color-space conversion easy";
> +    homepage = "https://github.com/jsvine/spectra";
> +    license = licenses.mit;
> +    maintainers = with maintainers; [ apraga ];

```suggestion
    maintainers = with lib.maintainers; [ apraga ];
```
