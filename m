From: "cything" <cything@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] lact: 0.6.0 -> 0.7.4
Date: Tue, 22 Apr 2025 16:33:27 +0000
Message-ID: <374771.c2821876275@nixpkgs.nixlore.dev>
In-Reply-To: <374771@nixpkgs.nixlore.dev>
References: <374771@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374771#issuecomment-2821876275
X-GitHub-Login: cything
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ```
>   environment.systemPackages = with pkgs; [
>     # ...
>     (callPackage ./lact.nix { })
>     # ...
> ];
> ```

@andi242  You are building against your nixpkgs which is why the test faild (old `hwdata`). If you do it the overlay way (the comment I linked above) it should work cause the flake will use the locked nixpkgs.
