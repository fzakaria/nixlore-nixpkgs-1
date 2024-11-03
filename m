From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] prometheus-kafka-adapter: init at 1.9.0
Date: Sun, 03 Nov 2024 20:43:08 +0000
Message-ID: <293953.rc1827062784@nixpkgs.nixlore.dev>
In-Reply-To: <293953.patch.db9c3ca9150d@nixpkgs.nixlore.dev>
References: <293953@nixpkgs.nixlore.dev> <293953.patch.db9c3ca9150d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293953#discussion_r1827062784
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pr/prometheus-kafka-adapter/package.nix b/pkgs/by-name/pr/prometheus-kafka-adapter/package.nix
> @@ -0,0 +1,31 @@
> [...]
> +
> +  meta = with lib; {
> +    description = "Prometheus remote write adapter for Apache Kafka";
> +    homepage = "https://github.com/Telefonica/prometheus-kafka-adapter";
> +    changelog = "https://github.com/Telefonica/prometheus-kafka-adapter/releases/tag/${src.rev}";
> +    license = licenses.asl20;
> +    maintainers = with maintainers; [ illustris ];
> +    mainProgram = pname;

```suggestion
    mainProgram = "prometheus-kafka-adapter";
```
See #277994 for justification.
