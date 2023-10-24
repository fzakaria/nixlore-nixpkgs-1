From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] certspotter: init at 0.17.0; nixos/certspotter: init
Date: Tue, 24 Oct 2023 23:45:08 +0000
Message-ID: <262915.rc1370950742@nixpkgs.nixlore.dev>
In-Reply-To: <262915.patch.f4aeeb9e81cc@nixpkgs.nixlore.dev>
References: <262915@nixpkgs.nixlore.dev> <262915.patch.f4aeeb9e81cc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262915#discussion_r1370950742
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/certspotter.md b/nixos/modules/services/monitoring/certspotter.md
> @@ -0,0 +1,74 @@
> [...]
> +
> +After catching up with the logs, Cert Spotter will start monitoring live
> +logs. As of the moment of writing this, it uses around **10 Mbps** of
> +traffic on average.
> +
> +## Hooks {#modules-services-certspotter-hooks}
> +
> +Certspotter supports running custom hooks instead of (or in addition to)

```suggestion
Cert Spotter supports running custom hooks instead of (or in addition to)
```
