From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/waagent: init module
Date: Sat, 07 Dec 2024 23:36:43 +0000
Message-ID: <362101.rc1874580455@nixpkgs.nixlore.dev>
In-Reply-To: <362101.patch.d07d8a5589f8@nixpkgs.nixlore.dev>
References: <362101@nixpkgs.nixlore.dev> <362101.patch.d07d8a5589f8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362101#discussion_r1874580455
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2505.section.md b/nixos/doc/manual/release-notes/rl-2505.section.md
> @@ -70,6 +70,8 @@
>  
>  - `nodePackages.ganache` has been removed, as the package has been deprecated by upstream.
>  
> +- `services.waagent` option has been added, making `/etc/waagent.conf` customizable. `virtualisation.azure.agent` option provided by `azure-agent.nix` module has been deprecated and the module will be removed in a future release.

I think this first part should be split into the "New Modules" section, mentioning the latter here
