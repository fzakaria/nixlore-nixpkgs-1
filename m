From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nordpass: init at 5.23.12
Date: Sun, 15 Dec 2024 16:31:08 +0000
Message-ID: <353552.rc1885758189@nixpkgs.nixlore.dev>
In-Reply-To: <353552.patch.3d759a4c84e6@nixpkgs.nixlore.dev>
References: <353552@nixpkgs.nixlore.dev> <353552.patch.3d759a4c84e6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353552#discussion_r1885758189
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/no/nordpass/package.nix b/pkgs/by-name/no/nordpass/package.nix
> @@ -0,0 +1,162 @@
> [...]
> +        "$out/share/applications/nordpass.desktop"
> +
> +      runHook postInstall
> +    '';
> +
> +    meta = with lib; {
> +      homepage = "https://nordpass.com/";
> +      description = "A secure and simple password manager for a stress-free online experience";

```suggestion
      description = "Secure and simple password manager for a stress-free online experience";
```
