From: "Janik-Haag" <Janik-Haag@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] ping_exporter: init at 1.1.0
Date: Sat, 02 Dec 2023 23:36:47 +0000
Message-ID: <266283.rc1412895808@nixpkgs.nixlore.dev>
In-Reply-To: <266283.patch.5d85f0eee841@nixpkgs.nixlore.dev>
References: <266283@nixpkgs.nixlore.dev> <266283.patch.5d85f0eee841@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266283#discussion_r1412895808
X-GitHub-Login: Janik-Haag
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/prometheus/exporters/ping.nix b/nixos/modules/services/monitoring/prometheus/exporters/ping.nix
> @@ -0,0 +1,57 @@
> [...]
> +in
> +{
> +  port = 9427; # The ping exporter listens on this port by default
> +
> +  # `extraOpts` is an attribute set which contains additional options
> +  # (and optional overrides for default options).
> +  # Note that this attribute is optional.
> +  extraOpts = {

```suggestion
  port = 9427;
  extraOpts = {
```
no needs for comments here either since this is also pretty standard for prometheus exporters.
