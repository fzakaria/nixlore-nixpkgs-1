From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] home-assistant-custom-lovelace-modules.restriction-card: init at 1.2.19
Date: Sun, 13 Jul 2025 20:34:25 +0000
Message-ID: <424387.rc2203515962@nixpkgs.nixlore.dev>
In-Reply-To: <424387.patch.089a8d87cb08@nixpkgs.nixlore.dev>
References: <424387@nixpkgs.nixlore.dev> <424387.patch.089a8d87cb08@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424387#discussion_r2203515962
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/home-assistant/custom-lovelace-modules/restriction-card/package.nix b/pkgs/servers/home-assistant/custom-lovelace-modules/restriction-card/package.nix
> @@ -0,0 +1,35 @@
> [...]
> +buildNpmPackage (finalAttrs: {
> +  pname = "restriction-card";
> +  version = "1.2.19";
> +
> +  src = fetchFromGitHub {
> +    owner = "iantrich";
> +    repo = "restriction-card";
> +    tag = "${finalAttrs.version}";

```suggestion
    tag = finalAttrs.version;
```
