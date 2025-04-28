From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mold: 2.38.0 -> 2.39.0
Date: Mon, 28 Apr 2025 21:07:06 +0000
Message-ID: <402472.rc2064739088@nixpkgs.nixlore.dev>
In-Reply-To: <402472.patch.59a57736847d@nixpkgs.nixlore.dev>
References: <402472@nixpkgs.nixlore.dev> <402472.patch.59a57736847d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402472#discussion_r2064739088
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -8427,7 +8427,6 @@ with pkgs;
>  
>    mold = callPackage ../by-name/mo/mold/package.nix {
>      stdenv = if stdenv.hostPlatform.isDarwin then overrideSDK stdenv "11.0" else stdenv;
> -    tbb = tbb_2021_11;

```diff
- tbb = tbb_2021_11;
+ tbb = tbb_2022_0;
```
