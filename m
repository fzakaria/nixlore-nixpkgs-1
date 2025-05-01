From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] kohighlights: init at 2.3.1.0
Date: Thu, 01 May 2025 16:54:56 +0000
Message-ID: <402909.rc2070508813@nixpkgs.nixlore.dev>
In-Reply-To: <402909.patch.d5e4bc3d068c@nixpkgs.nixlore.dev>
References: <402909@nixpkgs.nixlore.dev> <402909.patch.d5e4bc3d068c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402909#discussion_r2070508813
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ko/kohighlights/package.nix b/pkgs/by-name/ko/kohighlights/package.nix
> @@ -0,0 +1,80 @@
> [...]
> +python3Packages.buildPythonApplication rec {
> +  pname = "kohighlights";
> +  version = "2.3.1.0";
> +
> +  src = fetchFromGitHub {
> +    owner = "noembryo";
> +    repo = "KoHighlights";
> +    rev = "v${version}";

```suggestion
    tag = "v${version}";
```
