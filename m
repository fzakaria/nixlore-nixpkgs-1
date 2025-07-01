From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jdd: init at 0.2.0
Date: Tue, 01 Jul 2025 14:13:36 +0000
Message-ID: <421426.rc2177717450@nixpkgs.nixlore.dev>
In-Reply-To: <421426.patch.8826acf8157a@nixpkgs.nixlore.dev>
References: <421426@nixpkgs.nixlore.dev> <421426.patch.8826acf8157a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421426#discussion_r2177717450
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/jd/jdd/package.nix b/pkgs/by-name/jd/jdd/package.nix
> @@ -0,0 +1,33 @@
> [...]
> +buildGoModule (finalAttrs: rec {
> +  pname = "jdd";
> +  version = "0.1.1";
> +
> +  src = fetchFromGitHub {
> +    owner = "mahyarmirrashed";
> +    repo = "jdd";
> +    rev = "v${version}";

```suggestion
    tag = "v${version}";
```
