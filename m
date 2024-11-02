From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] kimai, nixos/kimai: init at 2.24.0
Date: Sat, 02 Nov 2024 20:39:26 +0000
Message-ID: <353187.rc1826792213@nixpkgs.nixlore.dev>
In-Reply-To: <353187.patch.29e586e508e6@nixpkgs.nixlore.dev>
References: <353187@nixpkgs.nixlore.dev> <353187.patch.29e586e508e6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353187#discussion_r1826792213
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ki/kimai/package.nix b/pkgs/by-name/ki/kimai/package.nix
> @@ -0,0 +1,61 @@
> [...]
> +  '';
> +
> +  passthru.tests = {
> +    kimai = nixosTests.kimai;
> +  }
> +
> +  meta = {
> +    description = "A web-based multi-user time-tracking application";

https://github.com/NixOS/nixpkgs/blob/ce22e018581f4c6076d0612d0cb4b85c29872ee6/pkgs/README.md#meta-attributes

```suggestion
    description = "Web-based multi-user time-tracking application";
```
