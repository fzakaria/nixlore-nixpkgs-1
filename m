From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] better-control: init at 6.11.6
Date: Thu, 03 Apr 2025 11:24:56 +0000
Message-ID: <395656.rc2026799673@nixpkgs.nixlore.dev>
In-Reply-To: <395656.patch.5ea028a8f6ac@nixpkgs.nixlore.dev>
References: <395656@nixpkgs.nixlore.dev> <395656.patch.5ea028a8f6ac@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395656#discussion_r2026799673
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/be/better-control/package.nix b/pkgs/by-name/be/better-control/package.nix
> @@ -0,0 +1,115 @@
> [...]
> +  version = "5.8";
> +  format = "other";
> +
> +  src = fetchFromGitHub {
> +    owner = "quantumvoid0";
> +    repo = "better-control";
> +    tag = version;
> +    sha256 = "sha256-FdT27KYbSLa1YqzERwI/J8szrOkAgjHn9nJv6ae9Ms4=";

```suggestion
    hash = "sha256-FdT27KYbSLa1YqzERwI/J8szrOkAgjHn9nJv6ae9Ms4=";
```
