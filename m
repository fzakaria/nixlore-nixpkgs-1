From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gradle: 8.4 -> 8.5
Date: Thu, 30 Nov 2023 09:29:42 +0000
Message-ID: <271141.rc1410394300@nixpkgs.nixlore.dev>
In-Reply-To: <271141.rc1410335488@nixpkgs.nixlore.dev>
References: <271141@nixpkgs.nixlore.dev> <271141.rc1410335488@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271141#discussion_r1410394300
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/build-managers/gradle/default.nix b/pkgs/development/tools/build-managers/gradle/default.nix
> @@ -128,10 +128,10 @@ rec {
> [...]
>  
>    gradle_8 = gen {
> -    version = "8.4";
> +    version = "8.5";
>      nativeVersion = "0.22-milestone-25";
> -    sha256 = "1bkjxw7i0lm17pdyyvka4xpl6z0cdj0izagphync6839i2pg66iy";
> -    defaultJava = jdk17;
> +    sha256 = "09hhlka9vc4xr8xa68d8qcvyhsaaicrmh210x0wif23a0s3ng4lx";

if this is too many changes, feel free to do it part of different PR, also If you wish I am happy to make that PR
