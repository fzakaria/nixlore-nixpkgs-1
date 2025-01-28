From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xephem: init at 4.2.0
Date: Tue, 28 Jan 2025 12:47:57 +0000
Message-ID: <294622.c2618909455@nixpkgs.nixlore.dev>
In-Reply-To: <294622@nixpkgs.nixlore.dev>
References: <294622@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294622#issuecomment-2618909455
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`nix-build -A pkgsCross.aarch64-multiplatform.xephem`
```
checking for /usr/X/include/X11/X.h... configure: error: cannot check for file existence when cross compiling
error: builder for '/nix/store/wspfnsz20ggyizwbf9icg8sma0q461cr-motif-aarch64-unknown-linux-gnu-2.3.8.drv' failed with exit code 1;
```
I see #375381 is already merged, I guess this error will go away once #294622 is merged, or if I sync the branch.
