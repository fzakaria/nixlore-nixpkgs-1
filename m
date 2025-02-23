From: "akotro" <akotro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/it-tools: init module
Date: Sun, 23 Feb 2025 15:33:31 +0000
Message-ID: <380162.c2676928517@nixpkgs.nixlore.dev>
In-Reply-To: <380162@nixpkgs.nixlore.dev>
References: <380162@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380162#issuecomment-2676928517
X-GitHub-Login: akotro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I added a forceSSL option that is false by default so a minimal configuration should now be something like this:
```nix
services.it-tools = {
  enable = true;
  nginx = {
    enable = true;
    domain = "it.domain.tld";
  };
};
```
