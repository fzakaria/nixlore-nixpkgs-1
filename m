From: "szlend" <szlend@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] CoreFoundation: apply hook to correct platform
Date: Mon, 29 Jan 2024 20:21:45 +0000
Message-ID: <284706.c1915496610@nixpkgs.nixlore.dev>
In-Reply-To: <284706@nixpkgs.nixlore.dev>
References: <284706@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284706#issuecomment-1915496610
X-GitHub-Login: szlend
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixed cross-compiling `aws-sdk-cpp`:

```
$ nix build -f . pkgsCross.muslpi.aws-sdk-cpp --sandbox -L --print-out-paths
/nix/store/66a4f2bshzysarkf1kdlskbzw0qwn6g5-aws-sdk-cpp-armv6l-unknown-linux-musleabihf-1.11.118
```
