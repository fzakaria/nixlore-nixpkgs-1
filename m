From: "aos" <aos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hypridle: 0.1.5 -> 0.1.6
Date: Sun, 30 Mar 2025 05:07:25 +0000
Message-ID: <394520.c2764388476@nixpkgs.nixlore.dev>
In-Reply-To: <394520@nixpkgs.nixlore.dev>
References: <394520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394520#issuecomment-2764388476
X-GitHub-Login: aos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tested it by building it locally and adding it via:
```
services.hypridle = {
  enable = true;
  package = pkgs.callPackage ./hypridle.nix { };
};
```
