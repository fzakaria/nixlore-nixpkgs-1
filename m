From: "pinage404" <pinage404@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pied: add and update dependencies
Date: Wed, 21 May 2025 20:13:58 +0000
Message-ID: <408544.rc2101083187@nixpkgs.nixlore.dev>
In-Reply-To: <408544.r2858995801@nixpkgs.nixlore.dev>
References: <408544@nixpkgs.nixlore.dev> <408544.r2858995801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408544#discussion_r2101083187
X-GitHub-Login: pinage404
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pi/pied/package.nix b/pkgs/by-name/pi/pied/package.nix
> @@ -25,11 +27,14 @@ flutter327.buildFlutterApplication rec {
>      gst_all_1.gst-plugins-base
>      gst_all_1.gst-plugins-good
>      gst_all_1.gst-plugins-bad
> +    killall
> +    piper-tts

to test, i have removed `piper` from my `$PATH` in my config

if i remove this line, i still have `piper` in my `$PATH`

||in `buildInputs`|not in `buildInputs`|
|:--|:--:|:--:|
|in `postInstall`|have `piper` :heavy_check_mark: |have `piper` :heavy_check_mark:|
|not in `postInstall`|no piper :x:|no piper :x:|

so i think, this line is not needed

```suggestion
```

maybe my test method is wrong ?
