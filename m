From: "genevieve-me" <genevieve-me@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: OpenGL driver failure on unstable after update
Date: Thu, 08 Feb 2024 00:50:11 +0000
Message-ID: <281009.c1933185029@nixpkgs.nixlore.dev>
In-Reply-To: <281009@nixpkgs.nixlore.dev>
References: <281009@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/281009#issuecomment-1933185029
X-GitHub-Login: genevieve-me
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am still having issues: this seems related to https://github.com/NixOS/nixpkgs/issues/238101 (Steam won't start without `-cef-disable-gpu`).

I'm on `nixos-unstable` faf912b086576fd1a15fca610166c98d47bc667e (latest as of 2024-02-07) and also have issues with `vkcube` ("No DRI3 support detected", as above). Possibly related, `glxinfo` can't identify my GPU and returns `OpenGL renderer string: llvmpipe (LLVM 16.0.6, 256 bits)`.
