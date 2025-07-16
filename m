From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] xfox: init at 1.0.0
Date: Wed, 16 Jul 2025 06:10:02 +0000
Message-ID: <425528.rc2209347768@nixpkgs.nixlore.dev>
In-Reply-To: <425528.patch.46a04bef6bce@nixpkgs.nixlore.dev>
References: <425528@nixpkgs.nixlore.dev> <425528.patch.46a04bef6bce@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425528#discussion_r2209347768
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/xf/xfox/package.nix b/pkgs/by-name/xf/xfox/package.nix
> @@ -0,0 +1,32 @@
> [...]
> +  pname = "xfox";
> +  version = "1.0.0";
> +  pyproject = true;
> +  src = fetchFromGitHub {
> +    owner = "pxlman";
> +    repo = "xfox";
> +    tag = "v${version}";
> +    sha256 = "sha256-gbcJ02ZaPqiCo0VHnVOYzrWR00dQXgKavFTgP+6rS34=";

```suggestion
    hash = "sha256-gbcJ02ZaPqiCo0VHnVOYzrWR00dQXgKavFTgP+6rS34=";
```
non-specific name is preferred
