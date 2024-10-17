From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nixos-containers: inherit {base,extra}Modules
Date: Thu, 17 Oct 2024 21:11:08 +0000
Message-ID: <349163.rc1805437898@nixpkgs.nixlore.dev>
In-Reply-To: <349163.patch.5032250e2363@nixpkgs.nixlore.dev>
References: <349163@nixpkgs.nixlore.dev> <349163.patch.5032250e2363@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349163#discussion_r1805437898
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/nixos-containers.nix b/nixos/modules/virtualisation/nixos-containers.nix
> @@ -494,7 +494,7 @@ in
>                '';
>                type = lib.mkOptionType {
>                  name = "Toplevel NixOS config";
> -                merge = loc: defs: (import "${toString config.nixpkgs}/nixos/lib/eval-config.nix" {

> 
> , also considering a completely different version can be loaded with the nixpkgs option.

~~Am I reading this wrong or isn't `config` the host `config`, and `config.nixpkgs` same nixpkgs as host nixpkgs?~~

Yes, I read it wrong
