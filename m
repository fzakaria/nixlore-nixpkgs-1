From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hadolint-sarif: init at 0.4.2
Date: Sat, 08 Jun 2024 14:51:13 +0000
Message-ID: <266577.rc1632056236@nixpkgs.nixlore.dev>
In-Reply-To: <266577.patch.9cb732179e23@nixpkgs.nixlore.dev>
References: <266577@nixpkgs.nixlore.dev> <266577.patch.9cb732179e23@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266577#discussion_r1632056236
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ha/hadolint-sarif/package.nix b/pkgs/by-name/ha/hadolint-sarif/package.nix
> @@ -0,0 +1,37 @@
> [...]
> +rustPlatform.buildRustPackage rec {
> +  pname = "hadolint-sarif";
> +  version = "0.4.2";
> +
> +  src = fetchFromGitHub {
> +    owner = "psastras";
> +    repo = "sarif-rs";
> +    rev = "${pname}-v${version}";

```suggestion
    rev = "hadolint-sarif-v${version}";
```
