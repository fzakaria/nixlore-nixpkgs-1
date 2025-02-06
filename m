From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] gpt4all: 3.4.2 -> 3.9.0
Date: Thu, 06 Feb 2025 08:17:05 +0000
Message-ID: <372723.rc1944286379@nixpkgs.nixlore.dev>
In-Reply-To: <372723.patch.a436a9dd6d61@nixpkgs.nixlore.dev>
References: <372723@nixpkgs.nixlore.dev> <372723.patch.a436a9dd6d61@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372723#discussion_r1944286379
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/st/string-view-lite/package.nix b/pkgs/by-name/st/string-view-lite/package.nix
> @@ -0,0 +1,34 @@
> [...]
> +stdenv.mkDerivation rec {
> +  pname = "string-view-lite";
> +  version = "1.8.0";
> +
> +  src = fetchFromGitHub {
> +    owner = "martinmoene";
> +    repo = "string-view-lite";
> +    rev = "v${version}";

```suggestion
    tag = "v${finalAttrs.version}";
```
