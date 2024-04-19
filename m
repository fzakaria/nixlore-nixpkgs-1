From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/redis: enable vmOverCommit by defaul; don't disable transparent hugepages
Date: Fri, 19 Apr 2024 08:03:43 +0000
Message-ID: <301064.rc1571992588@nixpkgs.nixlore.dev>
In-Reply-To: <301064.patch.5f349abc7bb2@nixpkgs.nixlore.dev>
References: <301064@nixpkgs.nixlore.dev> <301064.patch.5f349abc7bb2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301064#discussion_r1571992588
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/databases/redis.nix b/nixos/modules/services/databases/redis.nix
> @@ -59,7 +59,7 @@ in {
>        vmOverCommit = mkEnableOption ''
>          setting of vm.overcommit_memory to 1

```suggestion
        set `vm.overcommit_memory` sysctl to 1
```
