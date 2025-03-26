From: "paepckehh" <paepckehh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: Wazuh Server/Indexer/Dashboard/Agent
Date: Wed, 26 Mar 2025 21:46:51 +0000
Message-ID: <350236.c2755817826@nixpkgs.nixlore.dev>
In-Reply-To: <350236@nixpkgs.nixlore.dev>
References: <350236@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/350236#issuecomment-2755817826
X-GitHub-Login: paepckehh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hello, 
nixos wazuh server operator here. 
I have a nixos wazuh-server flake here: 

https://github.com/paepckehh/nixos/blob/main/server/monitoring/wazuh.nix

- uses a set of docker container (...)
- not much declarative configuration within wazuh itself 
- at least: easy & quick bootstrap, from service.wazuh-server.enable = true -> webgui login in seconds

Its fare from shiny, nice and perfect, but maybe is a start for a community approach to advance here.

I could prep this flake as nixos native module PR (service.wazuh-server.enable = true;).

Please vote or reply when you are interested into a native module integration.
