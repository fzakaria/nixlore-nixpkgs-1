From: "collares" <collares@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] Sage: Fix on Darwin
Date: Thu, 05 Sep 2024 12:58:37 +0000
Message-ID: <264126.c2331617678@nixpkgs.nixlore.dev>
In-Reply-To: <264126@nixpkgs.nixlore.dev>
References: <264126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264126#issuecomment-2331617678
X-GitHub-Login: collares
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Feyorsh Unfortunately Maxima failed to build on aarch64-darwin: https://hydra.nixos.org/build/271482748 and https://cache.nixos.org/log/jq3wzld79yzdqaxqlvlsyfa1x7nm8vk0-maxima-5.47.0.drv

```
;;; Compiling /private/tmp/nix-build-maxima-5.47.0.drv-0/maxima-5.47.0/src/cl-info.lisp.
;;; OPTIMIZE levels: Safety=2, Space=0, Speed=3, Debug=2
;;;
;;; Internal error:
;;;   in file cl-info.lisp, position 9508
;;;   at (DEFUN LOAD-INFO-HASHTABLES ...)
;;;   ** Wrong number of arguments passed to an anonymous function
;      - Binary file binary-ecl/cl-info.fas is old or does not exist. 
;        Compile (and load) source file /private/tmp/nix-build-maxima-5.47.0.drv-0/maxima-5.47.0/src/cl-info.lisp instead? y
;      - Should I bother you if this happens again? y
;      - Compiling source file
;        "/private/tmp/nix-build-maxima-5.47.0.drv-0/maxima-5.47.0/src/cl-info.lisp"
```
