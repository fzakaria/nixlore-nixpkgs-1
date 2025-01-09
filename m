From: "LinuxWhatA" <LinuxWhatA@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xunlei-uos: init at 1.0.0.5
Date: Thu, 09 Jan 2025 17:58:10 +0000
Message-ID: <372432.rc1909235459@nixpkgs.nixlore.dev>
In-Reply-To: <372432.rc1909199226@nixpkgs.nixlore.dev>
References: <372432@nixpkgs.nixlore.dev> <372432.rc1909199226@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372432#discussion_r1909235459
X-GitHub-Login: LinuxWhatA
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/xu/xunlei-bin/package.nix b/pkgs/by-name/xu/xunlei-bin/package.nix
> @@ -0,0 +1,90 @@
> [...]
> +  xunlei = stdenv.mkDerivation rec {
> +    pname = "xunlei";
> +    version = "1.0.0.5";
> +
> +    src =
> +      {
> +        x86_64-linux = fetchurl {
> +          url = "https://com-store-packages.uniontech.com/appstore/pool/appstore/c/com.xunlei.download/com.xunlei.download_${version}_amd64.deb";

感谢反馈，这个链接来自 [AUR](https://aur.archlinux.org/packages/xunlei-bin) 提供的源，我目前没有办法自动获取此链接，目前暂时需要手动前往 [AUR](https://aur.archlinux.org/packages/xunlei-bin) 查看源，我将尝试与作者联系寻求方法。

DeepL translator: Thanks for the feedback, this link is from the source provided by [AUR](https://aur.archlinux.org/packages/xunlei-bin), I currently do not have a way to get this link automatically, for the time being I need to manually go to [AUR](https://aur.archlinux.org/packages/xunlei-bin) to check the source, I will try to contact the author for a way to do this.
