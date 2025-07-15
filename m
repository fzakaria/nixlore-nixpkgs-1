From: "faukah" <faukah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] xfox: init at 1.0.0
Date: Tue, 15 Jul 2025 18:48:54 +0000
Message-ID: <425528.rc2208363998@nixpkgs.nixlore.dev>
In-Reply-To: <425528.patch.daacf34ef32d@nixpkgs.nixlore.dev>
References: <425528@nixpkgs.nixlore.dev> <425528.patch.daacf34ef32d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425528#discussion_r2208363998
X-GitHub-Login: faukah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/xf/xfox/default.nix b/pkgs/by-name/xf/xfox/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +  pname = "xfox";
> +  version = "1.0.0";
> +  pyproject = true;
> +  src = fetchFromGitHub rec {
> +    owner = "pxlman";
> +    repo = "xfox";
> +    rev = "v1.0.0";
> +    sha256 = "sha256-gbcJ02ZaPqiCo0VHnVOYzrWR00dQXgKavFTgP+6rS34=";

```suggestion
    hash = "sha256-gbcJ02ZaPqiCo0VHnVOYzrWR00dQXgKavFTgP+6rS34=";
```
