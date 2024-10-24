From: "pshirshov" <pshirshov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GraalVM Native Image is broken on Mac
Date: Thu, 24 Oct 2024 18:59:54 +0000
Message-ID: <350909.c2436133407@nixpkgs.nixlore.dev>
In-Reply-To: <350909@nixpkgs.nixlore.dev>
References: <350909@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/350909#issuecomment-2436133407
X-GitHub-Login: pshirshov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

By the way, on amd64 Macs these two variables are necessary:

```
                                        "-ENIX_CC_WRAPPER_TARGET_HOST_x86_64_apple_darwin",
                                        "-ENIX_BINTOOLS_WRAPPER_TARGET_HOST_x86_64_apple_darwin",
```
