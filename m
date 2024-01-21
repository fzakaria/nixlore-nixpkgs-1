From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dlib: use cuda and blas properly
Date: Sun, 21 Jan 2024 12:29:04 +0000
Message-ID: <279927.c1902613754@nixpkgs.nixlore.dev>
In-Reply-To: <279927@nixpkgs.nixlore.dev>
References: <279927@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279927#issuecomment-1902613754
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 279927 --extra-nixpkgs-config '{ allowUnfree = true; cudaSupport = true; cudaCapabilities = [ "8.6" ]; cudaEnableForwardCompat = false; }'` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package marked as broken and skipped:

- python312Packages.openturns

  14 packages failed to build:

- dlib
- openturns
- php81Extensions.pdlib
- php82Extensions.pdlib
- php83Extensions.pdlib
- python311Packages.dlib
- python311Packages.dlib.dist
- python311Packages.face-recognition
- python311Packages.face-recognition.dist
- python311Packages.openturns
- python312Packages.dlib
- python312Packages.dlib.dist
- python312Packages.face-recognition
- python312Packages.face-recognition.dist
