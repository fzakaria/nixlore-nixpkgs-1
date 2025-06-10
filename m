From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] crowdsec-firewall-bouncer: init at 0.0.33
Date: Tue, 10 Jun 2025 23:13:48 +0000
Message-ID: <412880.rc2138907707@nixpkgs.nixlore.dev>
In-Reply-To: <412880.patch.7895713afdbb@nixpkgs.nixlore.dev>
References: <412880@nixpkgs.nixlore.dev> <412880.patch.7895713afdbb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412880#discussion_r2138907707
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cr/crowdsec-firewall-bouncer/package.nix b/pkgs/by-name/cr/crowdsec-firewall-bouncer/package.nix
> @@ -0,0 +1,51 @@
> [...]
> +    tag = "v${version}";
> +    hash = "sha256-4fxxAW2sXGNxjsc75fd499ciuN8tjGqlpRIaHYUXwQ0=";
> +  };
> +
> +  vendorHash = "sha256-Bhp6Z2UlCJ32vdc3uINCGleZFP2WeUn/XK+Q29szUzQ=";
> +
> +  ldflags = [
> +    "-X github.com/crowdsecurity/go-cs-lib/version.Version=${src.tag}"

```suggestion
    "-X github.com/crowdsecurity/go-cs-lib/version.Version=v${finalAttrs.version}"
```
