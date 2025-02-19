From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] release: forbid use of `lib.fileset` in Nixpkgs
Date: Wed, 19 Feb 2025 22:36:49 +0000
Message-ID: <369694.c2669917545@nixpkgs.nixlore.dev>
In-Reply-To: <369694@nixpkgs.nixlore.dev>
References: <369694@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369694#issuecomment-2669917545
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

...nevermind! See the rather long comment I wrote up in https://github.com/NixOS/nix/pull/12512#issuecomment-2669914670. Tl;dr;

1. @edolstra convinced me the thing I wanted to do right away is in fact unworkable breakage for impure eval and thus for Nixpkgs. OK then! Can't do that; won't do that.
2. We can, and are, still making progress on the thing I want, but just in the pure eval case. There is no new union FS (including all the union FS semantics subtleties) in the case. And, in fact, the implementation is *more* robust than before.
