From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cwe-client-cli: init at 0.3.2
Date: Thu, 15 Aug 2024 15:34:55 +0000
Message-ID: <332936.rc1718579246@nixpkgs.nixlore.dev>
In-Reply-To: <332936.patch.f242ac49c810@nixpkgs.nixlore.dev>
References: <332936@nixpkgs.nixlore.dev> <332936.patch.f242ac49c810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332936#discussion_r1718579246
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cw/cwe-client-cli/package.nix b/pkgs/by-name/cw/cwe-client-cli/package.nix
> @@ -0,0 +1,37 @@
> [...]
> +  rustPlatform,
> +  fetchFromGitHub,
> +  pkg-config,
> +  glib,
> +  dbus,
> +  openssl_3,
> +}:
> +rustPlatform.buildRustPackage {

```suggestion
rustPlatform.buildRustPackage rec {
```
