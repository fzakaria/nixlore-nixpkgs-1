From: "sgvictorino" <sgvictorino@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/webdav: add package option
Date: Tue, 04 Feb 2025 17:57:32 +0000
Message-ID: <375129.c2634686902@nixpkgs.nixlore.dev>
In-Reply-To: <375129@nixpkgs.nixlore.dev>
References: <375129@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375129#issuecomment-2634686902
X-GitHub-Login: sgvictorino
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm personally running it from the unstable channel:
```nix
let
  unstable = import <nixos-unstable> { };
in
{
  services.webdav = {
    enable = true;
    package = unstable.webdav;
  };
}
```
