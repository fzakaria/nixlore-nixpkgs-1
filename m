From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Reapply "openobserve: 0.7.2 -> 0.8.1"
Date: Sun, 18 Feb 2024 14:10:29 +0000
Message-ID: <289751.rc1493774906@nixpkgs.nixlore.dev>
In-Reply-To: <289751.patch.f90974b6576f@nixpkgs.nixlore.dev>
References: <289751@nixpkgs.nixlore.dev> <289751.patch.f90974b6576f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289751#discussion_r1493774906
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/monitoring/openobserve/default.nix b/pkgs/servers/monitoring/openobserve/default.nix
> @@ -130,7 +138,7 @@ rustPlatform.buildRustPackage {
>    ];
>  
>    meta = with lib; {
> -    description = "10x easier, 🚀 140x lower storage cost, 🚀 high performance,  🚀 petabyte scale - Elasticsearch/Splunk/Datadog alternative for 🚀 (logs, metrics, traces";
> +    description = "A cloud-native observability platform built specifically for logs, metrics, traces, analytics & realtime user-monitoring.";

```suggestion
    description = "A cloud-native observability platform built specifically for logs, metrics, traces, analytics & realtime user-monitoring";
```
