From: "Tert0" <Tert0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hauk: init at 1.7.0
Date: Thu, 30 Jan 2025 18:10:08 +0000
Message-ID: <377050.rc1936076593@nixpkgs.nixlore.dev>
In-Reply-To: <377050.patch.fbf3d2edf784@nixpkgs.nixlore.dev>
References: <377050@nixpkgs.nixlore.dev> <377050.patch.fbf3d2edf784@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377050#discussion_r1936076593
X-GitHub-Login: Tert0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ha/hauk/package.nix b/pkgs/by-name/ha/hauk/package.nix
> @@ -0,0 +1,37 @@
> [...]
> +    cp -R ./backend-php/* $out/
> +    cp -R ./frontend/* $out/
> +
> +    runHook postInstall
> +  '';
> +
> +  meta = {
> +    description = "Hauk is a fully open source, self-hosted location sharing service.";

```suggestion
    description = "Hauk is a fully open source, self-hosted location sharing service";
```
See https://nixos.org/manual/nixpkgs/stable/#var-meta-description
