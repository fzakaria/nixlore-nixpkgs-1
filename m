From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] setools: refactor
Date: Thu, 06 Mar 2025 08:31:37 +0000
Message-ID: <383882.rc1982913805@nixpkgs.nixlore.dev>
In-Reply-To: <383882.patch.6c9e33016810@nixpkgs.nixlore.dev>
References: <383882@nixpkgs.nixlore.dev> <383882.patch.6c9e33016810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383882#discussion_r1982913805
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/se/setools/package.nix b/pkgs/by-name/se/setools/package.nix
> @@ -6,11 +6,15 @@
> [...]
>    checkpolicy,
>    withGraphics ? false,
> +
> +  # passthru
> +  nix-update-script,
>  }:
>  
>  python3.pkgs.buildPythonApplication rec {

```suggestion
python3Packages.buildPythonApplication rec {
```
