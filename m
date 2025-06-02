From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libkate: 0.4.1 -> 0.4.3
Date: Mon, 02 Jun 2025 22:44:34 +0000
Message-ID: <407531.rc2122286469@nixpkgs.nixlore.dev>
In-Reply-To: <407531.patch.21e7164d77ec@nixpkgs.nixlore.dev>
References: <407531@nixpkgs.nixlore.dev> <407531.patch.21e7164d77ec@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407531#discussion_r2122286469
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libkate/package.nix b/pkgs/by-name/li/libkate/package.nix
> @@ -1,34 +1,50 @@
> [...]
> -  version = "0.4.1";
> +  version = "0.4.3";
>  
> -  src = fetchurl {
> -    url = "https://storage.googleapis.com/google-code-archive-downloads/v2/code.google.com/libkate/${pname}-${version}.tar.gz";
> -    sha256 = "0s3vr2nxfxlf1k75iqpp4l78yf4gil3f0v778kvlngbchvaq23n4";
> +  src = fetchFromGitLab {
> +    domain = "gitlab.xiph.org/";

trailing slash looks wrong but does indeed work
