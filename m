From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] temporal-ui-server: init at 2.43.2
Date: Sat, 08 Nov 2025 04:29:36 +0000
Message-ID: <411164.rc2506193371@nixpkgs.nixlore.dev>
In-Reply-To: <411164.patch.5fc1ba194381@nixpkgs.nixlore.dev>
References: <411164@nixpkgs.nixlore.dev> <411164.patch.5fc1ba194381@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411164#discussion_r2506193371
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/te/temporal-ui-server/package.nix b/pkgs/by-name/te/temporal-ui-server/package.nix
> @@ -0,0 +1,39 @@
> [...]
> +  fetchFromGitHub,
> +  buildGoModule,
> +  nix-update-script,
> +}:
> +
> +buildGoModule (finalAttrs: {
> +  pname = "temporal-ui-server";
> +  version = "2.40.1";

```suggestion
  version = "2.43.2";
```
