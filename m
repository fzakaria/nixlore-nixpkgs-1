From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] freerouting: init at 2.1.0
Date: Wed, 08 Jan 2025 15:52:59 +0000
Message-ID: <371943.rc1907411563@nixpkgs.nixlore.dev>
In-Reply-To: <371943.patch.c344ec670a3e@nixpkgs.nixlore.dev>
References: <371943@nixpkgs.nixlore.dev> <371943.patch.c344ec670a3e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371943#discussion_r1907411563
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fr/freerouting/package.nix b/pkgs/by-name/fr/freerouting/package.nix
> @@ -0,0 +1,58 @@
> [...]
> +
> +  meta = {
> +    description = "Advanced PCB auto-router";
> +    homepage = "https://www.freerouting.org";
> +    changelog = "https://github.com/freerouting/freerouting/releases/tag/v${finalAttrs.version}";
> +    longDescription = ''
> +      Freerouting is an advanced autorouter for all PCB programs that support
> +      the standard Specctra or Electra DSN interface. '';

```suggestion
    longDescription = ''
      Freerouting is an advanced autorouter for all PCB programs that support
      the standard Specctra or Electra DSN interface.
    '';
```
I'm surprised that this is not enforced by `nixfmt`... I don't think it is valid formatting.
