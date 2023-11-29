From: "marcusramberg" <marcusramberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.afdko: fix build on clang
Date: Wed, 29 Nov 2023 13:43:41 +0000
Message-ID: <270651.r1755304132@nixpkgs.nixlore.dev>
In-Reply-To: <270651@nixpkgs.nixlore.dev>
References: <270651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270651#pullrequestreview-1755304132
X-GitHub-Login: marcusramberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Fixes the build on aarch64-darwin for me too

```
9 packages built:
noto-fonts-color-emoji python310Packages.afdko python310Packages.afdko.dist python310Packages.nototools python310Packages.nototools.dist python311Packages.afdko python311Packages.afdko.dist python311
Packages.nototools python311Packages.nototools.dist
```
Still builds fine on x86_64-linux

```
12 packages built:
deltachat-desktop noto-fonts-color-emoji python310Packages.afdko python310Packages.afdko.dist python310Packages.nototools python310Packages.nototools.dist python311Packages.afdko python311Packages.afdko.dist python311Packages.nototools python311Packages.nototools.dist twitter-color-emoji whatsapp-emoji-font
```

Reviewed-by: marcusramberg <marcusramberg@users.noreply.github.com>
