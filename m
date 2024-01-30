From: "weiwen99" <weiwen99@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: deepin-ocr-plugin-manager-unstable build failed
Date: Tue, 30 Jan 2024 08:24:43 +0000
Message-ID: <284941.c1916304952@nixpkgs.nixlore.dev>
In-Reply-To: <284941@nixpkgs.nixlore.dev>
References: <284941@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/284941#issuecomment-1916304952
X-GitHub-Login: weiwen99
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> You can exclude this package until the build is fixed
> 
> ```
> environment.deepin.excludePackages = [ pkgs.deepin.deepin-image-viewer ];
> ```
Thanks a lot for getting back to me so quickly and for your helpful suggestion!
