From: "poperigby" <poperigby@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/frigate: don't make nginx required
Date: Tue, 25 Mar 2025 01:15:32 +0000
Message-ID: <392929@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/392929
X-GitHub-Login: poperigby
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't know where the comment under the hostname option about nginx being the only supported reverse proxy comes from, as there are two other reverse proxies listed under the examples. 

I don't want to have to use nginx for Frigate, so I think it would be best to put it behind an option to have it automatically setup everything.

@mweinelt

---
GitHub: https://github.com/NixOS/nixpkgs/issues/392929
