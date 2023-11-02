From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] deltachat-desktop: 1.40.4 -> unstable-2023-11-02 (security)
Date: Thu, 02 Nov 2023 15:53:06 +0000
Message-ID: <265024.rc1380372225@nixpkgs.nixlore.dev>
In-Reply-To: <265024.patch.8a7a9d42810c@nixpkgs.nixlore.dev>
References: <265024@nixpkgs.nixlore.dev> <265024.patch.8a7a9d42810c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265024#discussion_r1380372225
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/deltachat-desktop/default.nix b/pkgs/applications/networking/instant-messengers/deltachat-desktop/default.nix
> @@ -33,16 +33,15 @@ let
>  in
>  buildNpmPackage rec {
>    pname = "deltachat-desktop";
> -  version = "1.40.4";
> +  version = "unstable-2023-10-02";

```suggestion
  version = "unstable-2023-11-02";
```
