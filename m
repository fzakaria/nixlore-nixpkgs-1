From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cobalt: move to by-name and modernize
Date: Thu, 13 Mar 2025 04:34:59 +0000
Message-ID: <389398.rc1992768214@nixpkgs.nixlore.dev>
In-Reply-To: <389398.patch.e8102bc46fc1@nixpkgs.nixlore.dev>
References: <389398@nixpkgs.nixlore.dev> <389398.patch.e8102bc46fc1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389398#discussion_r1992768214
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/cobalt/package.nix b/pkgs/by-name/co/cobalt/package.nix
> @@ -0,0 +1,41 @@
> [...]
> +  };
> +
> +  useFetchCargoVendor = true;
> +  cargoHash = "sha256-j2xmEoMV7lVhqj4lKWA3QdEDEGUpRlZc4ikZoDQJlB8=";
> +
> +  nativeInstallCheckInputs = [ versionCheckHook ];
> +  versionCheckProgramArg = [ "--version" ];
> +  versionCheckProgram = "${placeholder "out"}/bin/cobalt";

```suggestion
```
Shouldn't be necessary.
