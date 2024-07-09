From: "minijackson" <minijackson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ossia-score: 3.2.3-3 -> 3.2.4
Date: Tue, 09 Jul 2024 20:26:21 +0000
Message-ID: <325819.rc1671197961@nixpkgs.nixlore.dev>
In-Reply-To: <325819.patch.7459b7ce657e@nixpkgs.nixlore.dev>
References: <325819@nixpkgs.nixlore.dev> <325819.patch.7459b7ce657e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325819#discussion_r1671197961
X-GitHub-Login: minijackson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/os/ossia-score/package.nix b/pkgs/by-name/os/ossia-score/package.nix
> @@ -42,15 +42,15 @@
> [...]
> +  version = "3.2.4";
>  
>    src = fetchFromGitHub {
>      owner = "ossia";
>      repo = "score";
> -    rev = "v3.2.3-3";
> -    hash = "sha256-xRqsMKwuejbl+5ljYMFhQv/j1MfnFH5MGIn9rCQG/ro=";
> +    rev = "v3.2.4";

It might be better to just do this:

```suggestion
    rev = "v${finalAttrs.version}";
```
