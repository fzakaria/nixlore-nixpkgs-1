From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] finalmouse-udev-rules: init package
Date: Fri, 16 May 2025 10:02:08 +0000
Message-ID: <404038.rc2092750817@nixpkgs.nixlore.dev>
In-Reply-To: <404038.patch.24234fde08a2@nixpkgs.nixlore.dev>
References: <404038@nixpkgs.nixlore.dev> <404038.patch.24234fde08a2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404038#discussion_r2092750817
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fi/finalmouse-udev-rules/package.nix b/pkgs/by-name/fi/finalmouse-udev-rules/package.nix
> @@ -0,0 +1,37 @@
> [...]
> +  pname = "finalmouse-udev-rules";
> +  version = "0-unstable-2025-05-05";
> +
> +  src = fetchFromGitHub {
> +    owner = "teamfinalmouse";
> +    repo = "xpanel-linux-permissions";
> +    rev = "60c4ed794bd946e467559cc572cf25bb99bf04b6";
> +    hash = "sha256-E43jZwAgkfwbyylmemD+1n+ykDdv1q8TSp4vptUFteE=";

```suggestion
    hash = "sha256-E2xhm+8fFlxgIKjZlAvosLk/KgbmLk01BjK++y8laBc=";
```
