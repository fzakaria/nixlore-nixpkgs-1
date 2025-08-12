From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] age-plugin-openpgp-card: init at 0.1.1
Date: Tue, 12 Aug 2025 23:16:42 +0000
Message-ID: <417923.rc2271547578@nixpkgs.nixlore.dev>
In-Reply-To: <417923.patch.6514e0d864b5@nixpkgs.nixlore.dev>
References: <417923@nixpkgs.nixlore.dev> <417923.patch.6514e0d864b5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417923#discussion_r2271547578
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ag/age-plugin-openpgp-card/package.nix b/pkgs/by-name/ag/age-plugin-openpgp-card/package.nix
> @@ -0,0 +1,43 @@
> [...]
> +}:
> +rustPlatform.buildRustPackage (final: {
> +  pname = "age-plugin-openpgp-card";
> +  version = "0.1.1";
> +
> +  src = fetchFromGitHub {
> +    owner = "wiktor-k";
> +    repo = final.pname;

```suggestion
    repo = "age-plugin-openpgp-card";
```
This is an anti pattern as only this exact string will be true and very likely not any other
