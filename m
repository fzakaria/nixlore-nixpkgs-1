From: "lucasew" <lucasew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] emilua: 0.11.4 -> 0.11.6
Date: Fri, 25 Apr 2025 02:37:43 +0000
Message-ID: <401593.rc2059481518@nixpkgs.nixlore.dev>
In-Reply-To: <401593.patch.86e9dfb865d4@nixpkgs.nixlore.dev>
References: <401593@nixpkgs.nixlore.dev> <401593.patch.86e9dfb865d4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401593#discussion_r2059481518
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/emilua/default.nix b/pkgs/development/interpreters/emilua/default.nix
> @@ -28,39 +27,15 @@
> [...]
> +  version = "0.11.6";
> 
>    src = fetchFromGitLab {
>      owner = "emilua";
>      repo = "emilua";
>      tag = "v${finalAttrs.version}";
> -    hash = "sha256-CVEBFySsGT0f16Dim1Pw1GdDM0fWUKieRZyxHaDH3O4=";
> +    hash = "sha256-0mv3z7zbpl7z7amcak0f0w7hg4w39fap2wvw33chj0pw1929zxdg=";

```suggestion
    hash = "sha256-r/WfRAr8AgnZGHxzcZVLg5MHDwcOTMWqOv/Qu/75Y1c=";
```
