From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mesa: fix dylib rpath on darwin
Date: Thu, 19 Feb 2026 00:11:54 +0000
Message-ID: <413053.c3923941090@nixpkgs.nixlore.dev>
In-Reply-To: <413053@nixpkgs.nixlore.dev>
References: <413053@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413053#issuecomment-3923941090
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Still an issue...
```
$ ./result/bin/Xephyr
dyld[77585]: Library not loaded: @rpath/libgallium-26.0.0.dylib
  Referenced from: <7584FFFD-C8A1-3E1E-86B3-E933D6D04F08> /nix/store/4xa3hkcv449l9gfd2x9ahcp7gygkg3vq-mesa-26.0.0/lib/libGL.1.dylib
  Reason: no LC_RPATH's found
zsh: abort      ./result/bin/Xephyr
```
