From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gyroflow: 1.5.4-2024-09-05 -> 1.6.0
Date: Sat, 07 Dec 2024 06:52:05 +0000
Message-ID: <362262.rc1874345446@nixpkgs.nixlore.dev>
In-Reply-To: <362262.r2486417480@nixpkgs.nixlore.dev>
References: <362262@nixpkgs.nixlore.dev> <362262.r2486417480@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362262#discussion_r1874345446
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gy/gyroflow/no-static-zlib.patch b/pkgs/by-name/gy/gyroflow/no-static-zlib.patch
> @@ -3,4 +3,4 @@ index 8ba86bf..f6f00a0 100644
>  --- a/build.rs
>  +++ b/build.rs
>  @@ -203 +202,0 @@ fn main() {
> --            println!("cargo:rustc-link-lib=static:+whole-archive=z");
> +-            println!("cargo:rustc-link-lib=static:+whole-archive=z");

Unfortunately the patch has lost "\r" part of the "\r\n" newline and no longer applies
(I don't mind if moving to `by-name` is left for a separate PR if that is easier for you.)
