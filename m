From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] leo-lang: init at 3.4.0
Date: Sun, 27 Apr 2025 12:14:09 +0000
Message-ID: <378105.rc2062611858@nixpkgs.nixlore.dev>
In-Reply-To: <378105.patch.7fecb860b9c7@nixpkgs.nixlore.dev>
References: <378105@nixpkgs.nixlore.dev> <378105.patch.7fecb860b9c7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378105#discussion_r2062611858
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/le/leo-lang/package.nix b/pkgs/by-name/le/leo-lang/package.nix
> @@ -0,0 +1,49 @@
> [...]
> +rustPlatform.buildRustPackage rec {
> +  pname = "leo-lang";
> +  version = "2.4.1";
> +
> +  src = fetchFromGitHub {
> +    owner = "ProvableHQ";
> +    repo = "leo";
> +    tag = "v${version}";

```suggestion
    tag = "v${finalAttrs.version}";
```
