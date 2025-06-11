From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] timeliner: init at 0-unstable-2024-08-05
Date: Wed, 11 Jun 2025 12:06:40 +0000
Message-ID: <412417.rc2139964844@nixpkgs.nixlore.dev>
In-Reply-To: <412417.rc2117525736@nixpkgs.nixlore.dev>
References: <412417@nixpkgs.nixlore.dev> <412417.rc2117525736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412417#discussion_r2139964844
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ti/timeliner/package.nix b/pkgs/by-name/ti/timeliner/package.nix
> @@ -0,0 +1,32 @@
> [...]
> +  fetchFromGitHub,
> +  buildGoModule,
> +}:
> +
> +buildGoModule {
> +  pname = "timeliner";
> +  version = "1.0.0";
> +  goVersion = "1.20";

```suggestion
```
