From: "alois31" <alois31@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/sddm: allow running on wayland without xserver enabled
Date: Wed, 20 Mar 2024 14:29:48 +0000
Message-ID: <291913.r1949060898@nixpkgs.nixlore.dev>
In-Reply-To: <291913@nixpkgs.nixlore.dev>
References: <291913@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291913#pullrequestreview-1949060898
X-GitHub-Login: alois31
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

I get the following error:
```
       error: attribute 'setupCommands' missing
       at /nix/store/zbxf8dvm2mv47d41n80b4frszsz7skgw-nixpkgs/nixos/modules/services/display-managers/sddm.nix:24:7:
           23|     ${cfg.setupScript}
           24|     ${dmcfg.setupCommands}
             |       ^
           25|   '';
```
