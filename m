From: "Shawn8901" <Shawn8901@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/sddm: allow running on wayland without xserver enabled
Date: Wed, 20 Mar 2024 18:18:54 +0000
Message-ID: <291913.c2010304461@nixpkgs.nixlore.dev>
In-Reply-To: <291913@nixpkgs.nixlore.dev>
References: <291913@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291913#issuecomment-2010304461
X-GitHub-Login: Shawn8901
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I get the following error:
> 
> ```
>        error: attribute 'setupCommands' missing
>        at /nix/store/zbxf8dvm2mv47d41n80b4frszsz7skgw-nixpkgs/nixos/modules/services/display-managers/sddm.nix:24:7:
>            23|     ${cfg.setupScript}
>            24|     ${dmcfg.setupCommands}
>              |       ^
>            25|   '';
> ```

Fyi That should be covered by commit in https://github.com/NixOS/nixpkgs/pull/291913#discussion_r1531216665
