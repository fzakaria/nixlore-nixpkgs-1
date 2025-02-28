From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: pkgsLLVM.firefox-unwrapped
Date: Fri, 28 Feb 2025 00:01:01 +0000
Message-ID: <385466.c2689381043@nixpkgs.nixlore.dev>
In-Reply-To: <385466@nixpkgs.nixlore.dev>
References: <385466@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/385466#issuecomment-2689381043
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A temporary fix for the C++ stdlib issue has been to set:
```
HOST_CXXSTDLIB=c++
TARGET_CXXSTDLIB=c++
```

Another issue has cropped up as https://bugzilla.mozilla.org/show_bug.cgi?id=1951010.
