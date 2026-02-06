From: "jennifgcrl" <jennifgcrl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nebius: init at 0.12.64
Date: Fri, 06 Feb 2026 21:35:56 +0000
Message-ID: <411625.rc2776098645@nixpkgs.nixlore.dev>
In-Reply-To: <411625.rc2768473605@nixpkgs.nixlore.dev>
References: <411625@nixpkgs.nixlore.dev> <411625.rc2768473605@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411625#discussion_r2776098645
X-GitHub-Login: jennifgcrl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ne/nebius/package.nix b/pkgs/by-name/ne/nebius/package.nix
> @@ -0,0 +1,89 @@
> [...]
> +  installShellFiles,
> +  buildPackages,
> +  withShellCompletions ? stdenv.hostPlatform.emulatorAvailable buildPackages,
> +  # tests
> +  testers,
> +}:
> +let
> +  version = "0.12.64";

```suggestion
  version = "0.12.167";
```
