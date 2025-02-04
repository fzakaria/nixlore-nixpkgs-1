From: "donovanglover" <donovanglover@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/aerospike: remove obsolete parameter "paxos-single-replica-limit"
Date: Tue, 04 Feb 2025 17:59:23 +0000
Message-ID: <374174.rc1941660629@nixpkgs.nixlore.dev>
In-Reply-To: <374174.patch.0f62cbea252b@nixpkgs.nixlore.dev>
References: <374174@nixpkgs.nixlore.dev> <374174.patch.0f62cbea252b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374174#discussion_r1941660629
X-GitHub-Login: donovanglover
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/databases/aerospike.nix b/nixos/modules/services/databases/aerospike.nix
> @@ -13,7 +13,7 @@ let
>      service {
>        user aerospike
>        group aerospike
> -      paxos-single-replica-limit 1 # Number of nodes where the replica count is automatically reduced to 1.
> +#      paxos-single-replica-limit 1 # Number of nodes where the replica count is automatically reduced to 1.

```suggestion
```
