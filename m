From: "tomodachi94" <tomodachi94@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.{jaeger-client,opentracing}: drop
Date: Sun, 15 Dec 2024 19:45:23 +0000
Message-ID: <363656.rc1885829283@nixpkgs.nixlore.dev>
In-Reply-To: <363656.rc1885809868@nixpkgs.nixlore.dev>
References: <363656@nixpkgs.nixlore.dev> <363656.rc1885809868@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363656#discussion_r1885829283
X-GitHub-Login: tomodachi94
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2505.section.md b/nixos/doc/manual/release-notes/rl-2505.section.md
> @@ -64,6 +64,8 @@
>  
>  - The behavior of the `networking.nat.externalIP` and `networking.nat.externalIPv6` options has been changed. `networking.nat.forwardPorts` now only forwards packets destined for the specified IP addresses.
>  
> +- `python3Packages.jaeger-client` was removed because it was deprecated upstream. [OpenTelemetry](https://opentelemetry.io) is the recocmmended replacement.

Fixed, good catch 😆
