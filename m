From: "illustris" <illustris@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] prometheus-kafka-adapter: init at 1.9.0
Date: Tue, 19 Mar 2024 09:56:36 +0000
Message-ID: <293953.rc1530051903@nixpkgs.nixlore.dev>
In-Reply-To: <293953.rc1527629052@nixpkgs.nixlore.dev>
References: <293953@nixpkgs.nixlore.dev> <293953.rc1527629052@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293953#discussion_r1530051903
X-GitHub-Login: illustris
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

This is for brevity. Is there any good reason for this change?
