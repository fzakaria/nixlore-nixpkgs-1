From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] gnu-efi: 3.0.18 -> 4.0.0, adopt, modernise; gnu-efi_3: init at 3.0.19
Date: Sun, 16 Mar 2025 11:24:07 +0000
Message-ID: <388761.rc1997563992@nixpkgs.nixlore.dev>
In-Reply-To: <388761.patch.9fadf9802a05@nixpkgs.nixlore.dev>
References: <388761@nixpkgs.nixlore.dev> <388761.patch.9fadf9802a05@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388761#discussion_r1997563992
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gn/gnu-efi/package.nix b/pkgs/by-name/gn/gnu-efi/package.nix
> @@ -0,0 +1,69 @@
> [...]
> +stdenv.mkDerivation (finalAttrs: {
> +  pname = "gnu-efi";
> +  version = "4.0.0";
> +
> +  src = fetchFromGitHub {
> +    owner = "ncroxon";
> +    repo = "gnu-efi";
> +    rev = finalAttrs.version;

```suggestion
    tag = finalAttrs.version;
```
