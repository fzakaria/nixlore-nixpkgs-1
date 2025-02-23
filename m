From: "74k1" <74k1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/it-tools: init module
Date: Sun, 23 Feb 2025 02:24:36 +0000
Message-ID: <380162.c2676516710@nixpkgs.nixlore.dev>
In-Reply-To: <380162@nixpkgs.nixlore.dev>
References: <380162@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380162#issuecomment-2676516710
X-GitHub-Login: 74k1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey there!
Thanks a lot for implementing this as a nixos service. - Could you enable me to disable ACME & SSL so I can use my own proxy for this?
Currently if i try this, I get an error:
```nix
services.it-tools = {
  enable = true;
  nginx = {
    enable = true;
    domain = "it.domain.tld";
    forceSSL = false;
    enableACME = false;
  };
};
```

mentioned error:
```
error: The option `services.it-tools.nginx.enableACME' does not exist.
```
