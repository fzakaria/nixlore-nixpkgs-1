From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fanctrl: init at 1.0.3; add nixos module
Date: Tue, 29 Apr 2025 14:30:48 +0000
Message-ID: <388514.rc2066705711@nixpkgs.nixlore.dev>
In-Reply-To: <388514.patch.43b1db710b28@nixpkgs.nixlore.dev>
References: <388514@nixpkgs.nixlore.dev> <388514.patch.43b1db710b28@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388514#discussion_r2066705711
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fw/fw-fanctrl/package.nix b/pkgs/by-name/fw/fw-fanctrl/package.nix
> @@ -0,0 +1,48 @@
> [...]
> +  meta = with lib; {
> +    mainProgram = "fw-fanctrl";
> +    homepage = "https://github.com/TamtamHero/fw-fanctrl";
> +    description = "Simple systemd service to better control Framework Laptop's fan(s)";
> +    platforms = lib.platforms.linux;
> +    license = licenses.bsd3;
> +    maintainers = [ lib.maintainers.Svenum ];
> +  };

```suggestion
  meta = {
    mainProgram = "fw-fanctrl";
    homepage = "https://github.com/TamtamHero/fw-fanctrl";
    description = "Simple systemd service to better control Framework Laptop's fan(s)";
    platforms = lib.platforms.linux;
    license = lib.licenses.bsd3;
    maintainers = [ lib.maintainers.Svenum ];
  };
```
