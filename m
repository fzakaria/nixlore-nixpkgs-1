From: "NovaViper" <NovaViper@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sunshine: fix build with cudaSupport
Date: Wed, 22 Jan 2025 23:06:07 +0000
Message-ID: <375903.c2608447156@nixpkgs.nixlore.dev>
In-Reply-To: <375903@nixpkgs.nixlore.dev>
References: <375903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375903#issuecomment-2608447156
X-GitHub-Login: NovaViper
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@devusb Hey I just tried it again in my flake but got an entirely new error: `The package-lock.json in src is not the same as the in /nix/store/3ifp1zlman3wji94xrpplbi1kp4k9gqg-sunshine-ui-2025.118.151840-npm-deps`

[log.txt](https://github.com/user-attachments/files/18512594/log.txt)

I copied the contents of the PR along the [package-lock.json](https://github.com/NixOS/nixpkgs/blob/2364607ec91c0aa8f5028aead070ead6da27007b/pkgs/by-name/su/sunshine/package-lock.json) and [update.sh](https://github.com/NixOS/nixpkgs/blob/2364607ec91c0aa8f5028aead070ead6da27007b/pkgs/by-name/su/sunshine/updater.sh) files
