From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rust-stakeholder: init at 0-unstable-2025-03-15
Date: Sat, 22 Mar 2025 21:30:46 +0000
Message-ID: <390236.rc2008939689@nixpkgs.nixlore.dev>
In-Reply-To: <390236.patch.8333a23b7d9f@nixpkgs.nixlore.dev>
References: <390236@nixpkgs.nixlore.dev> <390236.patch.8333a23b7d9f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390236#discussion_r2008939689
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ru/rust-stakeholder/package.nix b/pkgs/by-name/ru/rust-stakeholder/package.nix
> @@ -0,0 +1,33 @@
> [...]
> +    rev = "aacdccbed72be34e0231e6d15cecb6d87a9a5ef6";
> +    hash = "sha256-YnXqvZlItCoAUEYUpRVQLM4fuLaf9Wd+OFY9ItSg25U=";
> +  };
> +
> +  useFetchCargoVendor = true;
> +  cargoHash = "sha256-NxO+7Wh8Ff6RPFtmbEa3EJszfDaZDXGWZDAoXPEAnpI=";
> +
> +  nativeInstallCheck = [ versionCheckHook ];

```suggestion
  nativeInstallCheck = [ versionCheckHook ];
  versionCheckProgramArg = "--version";
  doInstallCheck = true;
```
