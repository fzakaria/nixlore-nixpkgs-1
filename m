From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xenia-canary: init at 0-unstable-2025-06-07
Date: Mon, 09 Jun 2025 07:37:58 +0000
Message-ID: <415209.rc2135210720@nixpkgs.nixlore.dev>
In-Reply-To: <415209.patch.5616ef6f54ea@nixpkgs.nixlore.dev>
References: <415209@nixpkgs.nixlore.dev> <415209.patch.5616ef6f54ea@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415209#discussion_r2135210720
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/xe/xenia-canary/package.nix b/pkgs/by-name/xe/xenia-canary/package.nix
> @@ -0,0 +1,79 @@
> [...]
> +  pname = "xenia-canary";
> +  version = "422517c";
> +
> +  src = fetchFromGitHub {
> +    owner = "xenia-canary";
> +    repo = "xenia-canary";
> +    fetchSubmodules = true;
> +    rev = version;

```suggestion
    rev = "422517c673bba086c2b857946ae5a37ee35b8e50";
```
