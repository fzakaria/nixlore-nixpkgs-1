From: "Ekleog" <Ekleog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/26] nixos/auto-upgrade: introduce the concept of desync, for often-failing packages
Date: Fri, 28 Feb 2025 23:41:52 +0000
Message-ID: <385143.rc1976122232@nixpkgs.nixlore.dev>
In-Reply-To: <385143.rc1973430682@nixpkgs.nixlore.dev>
References: <385143@nixpkgs.nixlore.dev> <385143.rc1973430682@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385143#discussion_r1976122232
X-GitHub-Login: Ekleog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/tasks/auto-upgrade.nix b/nixos/modules/tasks/auto-upgrade.nix
> @@ -1,12 +1,84 @@
>  {

What you're mentioning is exactly what I tried to implement indeed! Just, I'm not sure I understand your point 4 :sweat_smile: 

In what you're suggesting, I guess `track` and `gate` are the two I'd prefer! I'd still love to hear feedback from other people, I hadn't noticed the negative connotation to `desync` at all :)
