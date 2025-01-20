From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lpac: init at 2.2.1
Date: Mon, 20 Jan 2025 21:59:31 +0000
Message-ID: <375370.rc1922872842@nixpkgs.nixlore.dev>
In-Reply-To: <375370.patch.a2247e78d5dd@nixpkgs.nixlore.dev>
References: <375370@nixpkgs.nixlore.dev> <375370.patch.a2247e78d5dd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375370#discussion_r1922872842
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/lp/lpac/package.nix b/pkgs/by-name/lp/lpac/package.nix
> @@ -0,0 +1,60 @@
> [...]
> +
> +  pname = "lpac";
> +  version = "2.2.1";
> +
> +  src = fetchFromGitHub {
> +    owner = "estkme-group";
> +    repo = "lpac";
> +    rev = "v${finalAttrs.version}";

```suggestion
    tag = "v${finalAttrs.version}";
```
