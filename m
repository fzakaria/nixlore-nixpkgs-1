From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dezoomify-rs: init at 2.12.4
Date: Sat, 03 Aug 2024 00:53:44 +0000
Message-ID: <330389.rc1702422469@nixpkgs.nixlore.dev>
In-Reply-To: <330389.patch.fc83b7abbdca@nixpkgs.nixlore.dev>
References: <330389@nixpkgs.nixlore.dev> <330389.patch.fc83b7abbdca@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330389#discussion_r1702422469
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/de/dezoomify-rs/package.nix b/pkgs/by-name/de/dezoomify-rs/package.nix
> @@ -0,0 +1,33 @@
> [...]
> +rustPlatform.buildRustPackage rec {
> +  pname = "dezoomify-rs";
> +  version = "2.12.4";
> +
> +  src = fetchFromGitHub {
> +    owner = "lovasoa";
> +    repo = "dezoomify-rs";
> +    rev = "v${version}";

```suggestion
    rev = "refs/tags/v${version}";
```
