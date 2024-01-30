From: "wineee" <wineee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: deepin-ocr-plugin-manager-unstable build failed
Date: Tue, 30 Jan 2024 07:37:58 +0000
Message-ID: <284941.c1916239715@nixpkgs.nixlore.dev>
In-Reply-To: <284941@nixpkgs.nixlore.dev>
References: <284941@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/284941#issuecomment-1916239715
X-GitHub-Login: wineee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You can exclude this package until the build is fixed
```
environment.deepin.excludePackages = [ pkgs.deepin.deepin-image-viewer ];
```
