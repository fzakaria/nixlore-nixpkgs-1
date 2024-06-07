From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fedimint: init at 0.3.2-rc.0
Date: Fri, 07 Jun 2024 21:01:55 +0000
Message-ID: <316309.rc1631683100@nixpkgs.nixlore.dev>
In-Reply-To: <316309.patch.bd36b3a05a1a@nixpkgs.nixlore.dev>
References: <316309@nixpkgs.nixlore.dev> <316309.patch.bd36b3a05a1a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316309#discussion_r1631683100
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fe/fedimint/package.nix b/pkgs/by-name/fe/fedimint/package.nix
> @@ -0,0 +1,98 @@
> [...]
> +, SystemConfiguration
> +}:
> +let
> +  gitRev = "bcc85e8201615b464f9369371d6640823ff12a1a";
> +in
> +rustPlatform.buildRustPackage {
> +  pname = "fedimint";
> +  version = "0.3.2";

```suggestion
  version = "0.3.2-rc.0";
```
