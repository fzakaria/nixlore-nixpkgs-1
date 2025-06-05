From: "paepckehh" <paepckehh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: Wazuh Server/Indexer/Dashboard/Agent
Date: Thu, 05 Jun 2025 16:54:48 +0000
Message-ID: <350236.c2945264112@nixpkgs.nixlore.dev>
In-Reply-To: <350236@nixpkgs.nixlore.dev>
References: <350236@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/350236#issuecomment-2945264112
X-GitHub-Login: paepckehh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have just added support for the latest upstream version, added a dedicated nixos service account as owner, done some fine tuning. 

https://github.com/paepckehh/nixos/blob/main/server/soc/wazuh.nix

So it is a stable, portable and  upstream compliant - future proof solution.

But the used, official upstream Wazuh project is still using 3x 1.3GB very huge, old, outdated  amazonlinux:2023 container. 

Im not comfortable to hide this mess and security clusterfuck as official service.wazuh.enabled nixos option.

That problem needs a solution upstream. Everything is plain golang code. 

From technical perspective it's pretty simple to build a single meta binary, statically linked, no dependencies, no containers, one config file. 

But that might hurt the need for commercial support contracts 💸.
