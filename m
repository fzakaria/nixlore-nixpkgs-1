From: "MayNiklas" <MayNiklas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] spoolman: init at 0.22.1
Date: Sun, 18 May 2025 10:22:00 +0000
Message-ID: <316110.rc2094469246@nixpkgs.nixlore.dev>
In-Reply-To: <316110.patch.c649478ee981@nixpkgs.nixlore.dev>
References: <316110@nixpkgs.nixlore.dev> <316110.patch.c649478ee981@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316110#discussion_r2094469246
X-GitHub-Login: MayNiklas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sp/spoolman/common.nix b/pkgs/by-name/sp/spoolman/common.nix
> @@ -0,0 +1,22 @@
> [...]
> +{
> +  inherit version;
> +
> +  src = fetchFromGitHub {
> +    owner = "Donkie";
> +    repo = "Spoolman";
> +    rev = "8f2cc05a7cf78ad1a5d38abd32018702b0578bce";
> +    hash = "sha256-bQh7BQLWlQklouZh1gELNS7VbBdqL1lyX5PFK/kZR/c";

```suggestion
    rev = "v${version}";
    hash = "sha256-EVGpwcjEh4u8Vtgu2LypqMqArYLZe7oh1qYhGZpgjh0=";
```
