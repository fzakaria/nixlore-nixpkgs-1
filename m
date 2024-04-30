From: "HannesGitH" <HannesGitH@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] WIP: flutter/dart: add android as `flutterTargetPlatform`
Date: Tue, 30 Apr 2024 17:54:11 +0000
Message-ID: <307983.c2086270230@nixpkgs.nixlore.dev>
In-Reply-To: <307983@nixpkgs.nixlore.dev>
References: <307983@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307983#issuecomment-2086270230
X-GitHub-Login: HannesGitH
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

unfortunately `ncurses`doesnt build in current unstable? :

```
error: builder for '/nix/store/dx4xm24c41a2qi09bf7bssz0mnz8i1nc-ncurses-abi5-compat-6.4.drv' failed to produce output path for output 'dev' at '/nix/store/dx4xm24c41a2qi09bf7bssz0mnz8i1nc-ncurses-abi5-compat-6.4.drv.chroot/nix/store/hhp9krlc6vkw7dyl7wrfrzw0xfcilz1f-ncurses-abi5-compat-6.4-dev'
error: 1 dependencies of derivation '/nix/store/63qhvi8s50jmcxdmpkpyx3dfz136hzw8-android-sdk-build-tools-34.0.0.drv' failed to build
error: 1 dependencies of derivation '/nix/store/lswlkmcl4k8a8lh3mlkhq9sbgpgiyx4n-androidsdk.drv' failed to build
```
