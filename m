From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] openthread-border-router: init at unstable-2024-10-18
Date: Mon, 21 Oct 2024 00:31:28 +0000
Message-ID: <332296.rc1807982919@nixpkgs.nixlore.dev>
In-Reply-To: <332296.patch.54885418ae59@nixpkgs.nixlore.dev>
References: <332296@nixpkgs.nixlore.dev> <332296.patch.54885418ae59@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332296#discussion_r1807982919
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/openthread-border-router/package.nix b/pkgs/by-name/op/openthread-border-router/package.nix
> @@ -0,0 +1,129 @@
> [...]
> +    inherit version;
> +    src = "${src}/src/web/web-service/frontend";
> +    npmDepsHash = "sha256-7UVfPICyIbHEClpr3p7eDR46OUzS8mVf6P7phnDpVLk=";
> +    dontNpmBuild = true;
> +  };
> +in
> +stdenv.mkDerivation {
> +

```suggestion
```
