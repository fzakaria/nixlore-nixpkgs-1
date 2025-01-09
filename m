From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] color-scheme-generator: init at 0.9.2.1
Date: Thu, 09 Jan 2025 17:37:58 +0000
Message-ID: <367239.rc1909213117@nixpkgs.nixlore.dev>
In-Reply-To: <367239.patch.d0df3b9fedea@nixpkgs.nixlore.dev>
References: <367239@nixpkgs.nixlore.dev> <367239.patch.d0df3b9fedea@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367239#discussion_r1909213117
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/color-scheme-generator/package.nix b/pkgs/by-name/co/color-scheme-generator/package.nix
> @@ -0,0 +1,47 @@
> [...]
> +  meta = {
> +    description = "Quickly generate color schemes for waybar from an image.";
> +    longDescription = ''
> +      color_scheme_generator is a command line utility used to analyze images and generate color themes from them given a path to an image.
> +      This command line utility behaves like a standard UNIX utility where the path to the image can be either piped in or sent a command line argument.
> +      The intended purpose of this application is to automatically create color themes for Waybar, but it can be used for the bar in AwesomeWM or other applications to theme based on the on an image. This utility has a cache for the image analysis. This means that once an image has been analyzed once, the result will be saved in the cache and when an image is analyzed again, the results will be returned instantly
> +    '';
> +    homepage = "https://github.com/nikolaizombie1/color_scheme_generator";

```suggestion
    homepage = "https://github.com/nikolaizombie1/color_scheme_generator";
    changelog = "https://github.com/nikolaizombie1/color_scheme_generator/releases/tag/v${version}";
```
