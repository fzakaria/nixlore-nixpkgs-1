From: "hatch01" <hatch01@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/onlyoffice: add extraConfig
Date: Tue, 04 Jun 2024 18:04:58 +0000
Message-ID: <317225.c2148113310@nixpkgs.nixlore.dev>
In-Reply-To: <317225@nixpkgs.nixlore.dev>
References: <317225@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/317225#issuecomment-2148113310
X-GitHub-Login: hatch01
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried to add this which according to this [line](https://github.com/NixOS/nixpkgs/blob/a2e77d0beadd25725a6e85aca1425b1de47ba92a/nixos/modules/services/web-apps/onlyoffice.nix#L232)
```nix
  environment.sessionVariables = {
    ALLOW_META_IP_ADDRESS = "true";
    ALLOW_PRIVATE_IP_ADDRESS = "true";
  };
```
But this does not seem to have any effect.
