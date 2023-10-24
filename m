From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/22] Replace simple activationScripts
Date: Tue, 24 Oct 2023 21:40:52 +0000
Message-ID: <263203.rc1370846049@nixpkgs.nixlore.dev>
In-Reply-To: <263203.patch.d300940637a7@nixpkgs.nixlore.dev>
References: <263203@nixpkgs.nixlore.dev> <263203.patch.d300940637a7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263203#discussion_r1370846049
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/tasks/network-interfaces.nix b/nixos/modules/tasks/network-interfaces.nix
> @@ -1406,14 +1406,7 @@ in
>            val = tempaddrValues.${opt}.sysctl;
>           in nameValuePair "net.ipv6.conf.${replaceStrings ["."] ["/"] i.name}.use_tempaddr" val));
>  
> -    # Set the host and domain names in the activation script.  Don't

looks like this landed in the wrong commit
