From: "misuzu" <misuzu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/clickhouse: Added Kafka engine/Keeper/S3 testcase
Date: Sun, 15 Jun 2025 17:52:37 +0000
Message-ID: <359653.rc2148632819@nixpkgs.nixlore.dev>
In-Reply-To: <359653.patch.2723c7650394@nixpkgs.nixlore.dev>
References: <359653@nixpkgs.nixlore.dev> <359653.patch.2723c7650394@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359653#discussion_r2148632819
X-GitHub-Login: misuzu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/clickhouse/kafka.nix b/nixos/tests/clickhouse/kafka.nix
> @@ -0,0 +1,172 @@
> [...]
> +    </clickhouse>
> +  '';
> +
> +  kafkaNamedCollection = pkgs.writeText "kafka.xml" kafkaNamedCollectionConfig;
> +in
> +{
> +  name = "clickhouse-kafka";
> +  meta.maintainers = with pkgs.lib.maintainers; [ ];

```suggestion
  meta.maintainers = with pkgs.lib.maintainers; [ jpds ];
```
LGTM otherwise
