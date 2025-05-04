From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] finalmouse-udev-rules: init package
Date: Sun, 04 May 2025 11:55:13 +0000
Message-ID: <404038.rc2072597282@nixpkgs.nixlore.dev>
In-Reply-To: <404038.patch.24234fde08a2@nixpkgs.nixlore.dev>
References: <404038@nixpkgs.nixlore.dev> <404038.patch.24234fde08a2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404038#discussion_r2072597282
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fi/finalmouse-udev-rules/package.nix b/pkgs/by-name/fi/finalmouse-udev-rules/package.nix
> @@ -0,0 +1,33 @@
> [...]
> +  pname = "finalmouse-udev-rules";
> +  version = "unstable-2025-05-04";
> +
> +  src = fetchFromGitHub {
> +    owner = "teamfinalmouse";
> +    repo = "xpanel-linux-permissions";
> +    rev = "02a498fc9c9f39e73fa8477e3af1f2032812e98f";
> +    sha256 = "sha256-E43jZwAgkfwbyylmemD+1n+ykDdv1q8TSp4vptUFteE=";

```suggestion
    hash = "sha256-E43jZwAgkfwbyylmemD+1n+ykDdv1q8TSp4vptUFteE=";
```
- #325892
