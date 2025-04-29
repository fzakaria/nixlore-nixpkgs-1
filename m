From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] traceshark: init at unstable-2025-04-13
Date: Tue, 29 Apr 2025 03:57:25 +0000
Message-ID: <398344.rc2065388855@nixpkgs.nixlore.dev>
In-Reply-To: <398344.patch.d59527d27e4c@nixpkgs.nixlore.dev>
References: <398344@nixpkgs.nixlore.dev> <398344.patch.d59527d27e4c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398344#discussion_r2065388855
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tr/traceshark/package.nix b/pkgs/by-name/tr/traceshark/package.nix
> @@ -0,0 +1,34 @@
> [...]
> +  stdenv,
> +  fetchFromGitHub,
> +  qt6Packages,
> +}:
> +
> +stdenv.mkDerivation {
> +  pname = "traceshark";
> +  version = "unstable-2025-04-13";

```suggestion
  version = "0.9.15-unstable-2025-04-13";
```
