From: "aca" <aca@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: python3.11-k5test-0.10.4
Date: Wed, 05 Jun 2024 03:16:02 +0000
Message-ID: <314569.c2148776932@nixpkgs.nixlore.dev>
In-Reply-To: <314569@nixpkgs.nixlore.dev>
References: <314569@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/314569#issuecomment-2148776932
X-GitHub-Login: aca
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
nixpkgs-unstable.url = "github:NixOS/nixpkgs/master";
darwin = {
  url = "github:LnL7/nix-darwin/master";
  inputs.nixpkgs.follows = "nixpkgs-unstable";
};
```
this is unsafe, but works for now. (for flakes)
