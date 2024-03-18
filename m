From: "addy419" <addy419@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: asusd-user service fails to start - core dump
Date: Mon, 18 Mar 2024 16:12:34 +0000
Message-ID: <296743.c2004348064@nixpkgs.nixlore.dev>
In-Reply-To: <296743@nixpkgs.nixlore.dev>
References: <296743@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/296743#issuecomment-2004348064
X-GitHub-Login: addy419
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With this in my configuration.nix
```
  services = {
    asusd = {
      enable = true;
      enableUserService = true;
    };
  };
```
I am using the unstable channel:
```
  inputs = {
    nixpkgs.url = "nixpkgs/nixos-unstable";
    }
```
