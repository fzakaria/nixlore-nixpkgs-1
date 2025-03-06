From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libinotify-kqueue: 20180201 -> 20240724
Date: Thu, 06 Mar 2025 10:35:13 +0000
Message-ID: <387512.rc1983110816@nixpkgs.nixlore.dev>
In-Reply-To: <387512.patch.ca13ff05b7fb@nixpkgs.nixlore.dev>
References: <387512@nixpkgs.nixlore.dev> <387512.patch.ca13ff05b7fb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387512#discussion_r1983110816
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libinotify-kqueue/package.nix b/pkgs/by-name/li/libinotify-kqueue/package.nix
> @@ -2,23 +2,41 @@
> [...]
>      repo = "libinotify-kqueue";
>      rev = version;
> -    sha256 = "sha256-9A5s8rPGlRv3KbxOukk0VB2IQrDxVjklO5RB+IA1cDY=";
> +    sha256 = "sha256-m59GWrx5C+JXDbhVdKx+SNSn8wwIKyW+KlXabNi17A0=";
>    };
>  
> +  patches = [
> +    (fetchpatch {

```suggestion
    # https://github.com/libinotify-kqueue/libinotify-kqueue/pull/23
    (fetchpatch {
```
