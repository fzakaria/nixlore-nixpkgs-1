From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] splice.nix: Handle maybe throw sets
Date: Wed, 04 Dec 2024 19:41:07 +0000
Message-ID: <360602.c2518406818@nixpkgs.nixlore.dev>
In-Reply-To: <360602@nixpkgs.nixlore.dev>
References: <360602@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360602#issuecomment-2518406818
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Maybe extract the use of `lib` to the topmost place that it could occur?
> 
> ```
> lib:
> 
> let
>   inherit (lib) ...;
> in
> 
> pkgs: actuallySplice:
> ```

That's already in https://github.com/NixOS/nixpkgs/pull/341067 put it's unknown if it improves performance
