From: "aehlig" <aehlig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] justbuild: 1.2.1 -> 1.2.2
Date: Sat, 04 Nov 2023 17:42:43 +0000
Message-ID: <264198.c1793505263@nixpkgs.nixlore.dev>
In-Reply-To: <264198@nixpkgs.nixlore.dev>
References: <264198@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264198#issuecomment-1793505263
X-GitHub-Login: aehlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


> Perhaps the tag was force-pushed?

No, the tag was not modified; it still points to https://github.com/just-buildsystem/justbuild/commit/e1ee04684c34ae30ac3c91b6753e99a81a9dc51c as it always has.

Moreover, the source archive ...
```
/tmp>rm v1.2.2.tar.gz 
/tmp>curl -L --output v1.2.2.tar.gz https://github.com/just-buildsystem/justbuild/archive/refs/tags/v1.2.2.tar.gz
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
100  731k    0  731k    0     0   854k      0 --:--:-- --:--:-- --:--:--  854k
/tmp>sha256sum v1.2.2.tar.gz 
6a9c8c9793e9f1ad9f57ac81856c8263929a41a7346d01a4a57df2bb1b33db4e  v1.2.2.tar.gz
/tmp>
```
... still has the same checksum as witnessed by [other](https://aur.archlinux.org/cgit/aur.git/tree/PKGBUILD?h=justbuild&id=48d34966bd35ffef3d4fc5e09e7ae8b1050d13d4#n15) [distros](https://github.com/void-linux/void-packages/blob/9bffb355062302cd17ca4cc297681d3b6b5c300a/srcpkgs/justbuild/template#L16) shortly after the release.
