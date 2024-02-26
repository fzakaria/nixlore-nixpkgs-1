From: "chewblacka" <chewblacka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] decent-sampler: 1.9.4 -> 1.10.0
Date: Mon, 26 Feb 2024 09:19:16 +0000
Message-ID: <291377.rc1502273781@nixpkgs.nixlore.dev>
In-Reply-To: <291377.rc1501968833@nixpkgs.nixlore.dev>
References: <291377@nixpkgs.nixlore.dev> <291377.rc1501968833@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291377#discussion_r1502273781
X-GitHub-Login: chewblacka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/de/decent-sampler/package.nix b/pkgs/by-name/de/decent-sampler/package.nix
> @@ -10,22 +12,40 @@
> [...]
> -
>        url = "https://archive.org/download/decent-sampler-linux-static-download-mirror/Decent_Sampler-${version}-Linux-Static-x86_64.tar.gz";
> -      hash = "sha256-lTp/mukCwLNyeTcBT68eqa7aD0o11Bylbd93A5VCILU=";
> +      hash = "sha256-KYCf/F2/ziuXDHim4FPZQBARiSywvQDJBzKbHua+3SM=";
> +    };
> +
> +    icon = fetchurl {
> +      url = "https://aur.archlinux.org/cgit/aur.git/plain/decent-sampler.png?h=decent-sampler-bin";

Thanks have incorporated all your suggestions. Also changed `categories` to `[ "Audio" "AudioVideo" ]` in the desktopitem as it was giving a warning otherwise. 

Not sure what to do about the icon. The icon is basically a small black "d s" which is admittedly very difficult to see due to both size & colour. I don't think it's a huge deal coming from the AUR (there seem to be a lot of AUR links in nixpkgs), and the internet archive dropbox-mirror was set up by the AUR maintainer. So this whole package is somewhat dependent on AUR. Having said that, aesthetically I agree, the visibility of the icon is terrible. I found one or two other much better light coloured "d s" icons, but either from the apple app store, or facebook, or some third party website. I could possibly grab an icon from one of those places, but then would have to host it somewhere. Let me know what you think.

Many thanks for the feedback. Much appreciated!
