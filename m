From: "ruffsl" <ruffsl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: obs-backgroundremoval fails to build with CUDA enabled
Date: Sun, 24 Aug 2025 21:05:44 +0000
Message-ID: <335605.c3218377014@nixpkgs.nixlore.dev>
In-Reply-To: <335605@nixpkgs.nixlore.dev>
References: <335605@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/335605#issuecomment-3218377014
X-GitHub-Login: ruffsl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ```nix
>    cudnnSupport = true;
> ```

Small tangent: is this `cudnnSupport` option still a thing?
Search doesn't return any result in the current codebase:

https://github.com/search?q=repo%3ANixOS%2Fnixpkgs%20cudnnSupport&type=code
