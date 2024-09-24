From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] modules/virtualisation: add shared options, merge various diskSize options
Date: Tue, 24 Sep 2024 10:06:20 +0000
Message-ID: <341058.rc1773048853@nixpkgs.nixlore.dev>
In-Reply-To: <341058.rc1773041638@nixpkgs.nixlore.dev>
References: <341058@nixpkgs.nixlore.dev> <341058.rc1773041638@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341058#discussion_r1773048853
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/virtualisation-options.nix b/nixos/modules/virtualisation/virtualisation-options.nix
> @@ -0,0 +1,61 @@
> [...]
> +{
> +  diskSize =
> +    { lib, config, ... }:
> +    let
> +      t = lib.types;
> +    in
> +    {
> +      inherit _file key;

> Additional options can be migrated over time from

Doesn't really belong in code. It'd be better to open a an issue for "project status"-like info.
