From: "nickgerace" <nickgerace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages.system76: 1.0.16 -> 1.0.17
Date: Wed, 18 Dec 2024 18:30:55 +0000
Message-ID: <365787.c2552008128@nixpkgs.nixlore.dev>
In-Reply-To: <365787@nixpkgs.nixlore.dev>
References: <365787@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365787#issuecomment-2552008128
X-GitHub-Login: nickgerace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ahoneybun there's a few ways, but one overkill (but surefire) way is to use the fork and the branch if you are are using a flake to drive your NixOS configuration.
```nix
inputs.nixpkgs = {
  url = "github:<username>/<nixpkgs-forked-repo-name>/<branch>";
};
```
I _think_ this would look like the following:
```nix
inputs.nixpkgs = {
  url = "github:khumba/nixpkgs/system76-linux-6.12";
};
```
I'm away from my NixOS system at the moment, otherwise I'd try it myself.
