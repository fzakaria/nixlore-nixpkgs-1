From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] i3: 4.23 -> 4.24
Date: Tue, 12 Nov 2024 21:25:16 +0000
Message-ID: <355441.rc1838792812@nixpkgs.nixlore.dev>
In-Reply-To: <355441.patch.edb5aee09b39@nixpkgs.nixlore.dev>
References: <355441@nixpkgs.nixlore.dev> <355441.patch.edb5aee09b39@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355441#discussion_r1838792812
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/window-managers/i3/default.nix b/pkgs/applications/window-managers/i3/default.nix
> @@ -1,40 +1,101 @@
> [...]
> -  src = fetchurl {
> -    url = "https://i3wm.org/downloads/${pname}-${version}.tar.xz";
> -    sha256 = "sha256-YQJqcZbJE50POq3ScZfosyDFduOkUOAddMGspIQETEY=";
> +  src = fetchFromGitHub {
> +    owner = "i3";
> +    repo = "i3";
> +    rev = "refs/tags/${finalAttrs.version}";
> +    sha256 = "sha256-2tuhfB/SMN+osCBfZtw/yDPhNNEhBH4Qo6dexpqVWYk=";

```suggestion
    hash = "sha256-2tuhfB/SMN+osCBfZtw/yDPhNNEhBH4Qo6dexpqVWYk=";
```
