From: "lorinder" <lorinder@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: darling
Date: Thu, 30 Jan 2025 17:50:23 +0000
Message-ID: <339985.c2625183179@nixpkgs.nixlore.dev>
In-Reply-To: <339985@nixpkgs.nixlore.dev>
References: <339985@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/339985#issuecomment-2625183179
X-GitHub-Login: lorinder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

hasn't been building for me on nixos for a while at this point.  Looking at the build log, I see this error repeatedly:
```
In file included from /build/source/src/external/cctools-port/cctools/ld64/src/ld/code-sign-blobs/blob.cpp:29:
/build/source/src/external/cctools-port/cctools/ld64/src/ld/code-sign-blobs/blob.h:185:60: error: no member named 'clone' in 'Security::BlobCore'
  185 |         { assert(validateBlob()); return specific(this->BlobCore::clone());     }
      |                                                         ~~~~~~~~~~^
1 error generated.
```
