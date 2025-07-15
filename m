From: "faukah" <faukah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] xfox: init at 1.0.0
Date: Tue, 15 Jul 2025 18:42:38 +0000
Message-ID: <425528.rc2208343119@nixpkgs.nixlore.dev>
In-Reply-To: <425528.patch.daacf34ef32d@nixpkgs.nixlore.dev>
References: <425528@nixpkgs.nixlore.dev> <425528.patch.daacf34ef32d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425528#discussion_r2208343119
X-GitHub-Login: faukah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/xf/xfox/default.nix b/pkgs/by-name/xf/xfox/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +python3Packages.buildPythonApplication rec {
> +  pname = "xfox";
> +  version = "1.0.0";
> +  pyproject = true;
> +  src = fetchFromGitHub rec {
> +    owner = "pxlman";
> +    repo = "xfox";
> +    rev = "v1.0.0";

```suggestion
    tag = "v${version}";
```
