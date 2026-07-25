From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/containers: new registries.settings option, deprecate others
Date: Sat, 25 Jul 2026 16:41:00 +0000
Message-ID: <358180.rc3650551294@nixpkgs.nixlore.dev>
In-Reply-To: <358180.patch.3b94d36d7d41@nixpkgs.nixlore.dev>
References: <358180@nixpkgs.nixlore.dev> <358180.patch.3b94d36d7d41@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358180#discussion_r3650551294
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2611.section.md b/nixos/doc/manual/release-notes/rl-2611.section.md
> @@ -83,6 +83,12 @@
>  
>  - Apache Kafka has dropped support for ZooKeeper mode. The `apacheKafka_3_9` and `apacheKafka_4_0` packages have been removed, as every remaining packaged version is KRaft-only. The `services.apache-kafka.zookeeper` option (previously an alias for `services.apache-kafka.settings."zookeeper.connect"`) has been removed; migrate your cluster to [KRaft](#module-services-apache-kafka-kraft) mode instead.
>  
> +- `virtualisation.registries.block` / `insecure` / `search` were deprecated,

All the options are missing containers in them.
