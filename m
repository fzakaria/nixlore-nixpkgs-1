From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ruffle: nightly-2023-04-10 -> nightly-2024-02-09
Date: Sun, 21 Jan 2024 05:27:36 +0000
Message-ID: <282460.rc1460720845@nixpkgs.nixlore.dev>
In-Reply-To: <282460.patch.dfbb330b7b0e@nixpkgs.nixlore.dev>
References: <282460@nixpkgs.nixlore.dev> <282460.patch.dfbb330b7b0e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/282460#discussion_r1460720845
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/emulators/ruffle/default.nix b/pkgs/applications/emulators/ruffle/default.nix
> @@ -19,13 +19,13 @@
> [...]
> +  version = "nightly-2024-01-21";
>  
>    src = fetchFromGitHub {
>      owner = "ruffle-rs";
>      repo = pname;
>      rev = version;
> -    sha256 = "sha256-u5Ri9KnYzE3JedUP9fGgYeG8G9uxrL6/zt3KPiKjhU0=";
> +    sha256 = "sha256-CcjG8Gtwdrs3j6AnYiUbM+gcRnSUmPpLx/yNfu2JJqo=";

```suggestion
    hash = "sha256-CcjG8Gtwdrs3j6AnYiUbM+gcRnSUmPpLx/yNfu2JJqo=";
```
