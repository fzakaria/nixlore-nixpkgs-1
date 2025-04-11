From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Module Request: nixos/libfprint-focaltech
Date: Fri, 11 Apr 2025 04:08:13 +0000
Message-ID: <397758.c2795784249@nixpkgs.nixlore.dev>
In-Reply-To: <397758@nixpkgs.nixlore.dev>
References: <397758@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/397758#issuecomment-2795784249
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I feel like that's something that [`nixos-hardware`](https:///github.com/NixOS/nixos-hardware) should handle? Not sure if there's a precedent for in-tree NixOS modules to be made explicitly for exotic hardware configurations.

Also, please wrap your code using triple backticks (````</code>), like so:
````
```nix
let
  a = 1;
in
{
  x = a;
}
```
````
