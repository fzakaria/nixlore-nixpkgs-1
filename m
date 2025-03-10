From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/postgresql: fix merging of shared_preload_libraries option
Date: Mon, 10 Mar 2025 17:36:42 +0000
Message-ID: <388754.c2711349916@nixpkgs.nixlore.dev>
In-Reply-To: <388754@nixpkgs.nixlore.dev>
References: <388754@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388754#issuecomment-2711349916
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I get this error now:

```
       error: The option `services.postgresql.settings.shared_preload_libraries' has conflicting definition values:
       - In `/nix/store/gn56z7lky5l5hxr27ywbp37585dfy985-source/modules/postgres.nix': "pg_stat_statements"
       - In `/nix/store/gn56z7lky5l5hxr27ywbp37585dfy985-source/modules/postgres.nix': "pg_repack"
       Use `lib.mkForce value` or `lib.mkDefault value` to change the priority on any of these definitions.
```

https://github.com/NuschtOS/nixos-modules/blob/518f78bafdd1b00bb620d53d12026007c5124086/modules/postgres.nix#L188
