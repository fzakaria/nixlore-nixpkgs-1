From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] plan-exporter: init at 0.0.6
Date: Tue, 11 Mar 2025 23:12:22 +0000
Message-ID: <388935.rc1990257442@nixpkgs.nixlore.dev>
In-Reply-To: <388935.patch.954d7a973791@nixpkgs.nixlore.dev>
References: <388935@nixpkgs.nixlore.dev> <388935.patch.954d7a973791@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388935#discussion_r1990257442
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pl/plan-exporter/package.nix b/pkgs/by-name/pl/plan-exporter/package.nix
> @@ -0,0 +1,23 @@
> [...]
> +    rev = "v${version}";
> +    hash = "sha256-Csp57wmkDA8b05hmKbk1+bGtORFgNls7I01A0irTKao=";
> +  };
> +  vendorHash = null;
> +
> +  meta = {
> +    description = "Query plan exporter for psql";
> +    homepage = "https://github.com/agneum/plan-exporter";

```suggestion
    homepage = "https://github.com/agneum/plan-exporter";
    changelog = "https://github.com/agneum/plan-exporter/releases/tag/v${version}";
```
