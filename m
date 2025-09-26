From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nvme-rs: init
Date: Fri, 26 Sep 2025 23:56:57 +0000
Message-ID: <410730.rc2383694316@nixpkgs.nixlore.dev>
In-Reply-To: <410730.r3274249963@nixpkgs.nixlore.dev>
References: <410730@nixpkgs.nixlore.dev> <410730.r3274249963@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410730#discussion_r2383694316
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2505.section.md b/nixos/doc/manual/release-notes/rl-2505.section.md
> @@ -247,6 +247,8 @@ Alongside many enhancements to NixOS modules and general system improvements, th
>    Prometheus exporter for custom eBPF metrics. Available as
>    [services.prometheus.exporters.ebpf](#opt-services.prometheus.exporters.ebpf.enable).
>  
> +- [nvme-rs](https://github.com/liberodark/nvme-rs), NVMe monitoring [services.nvme-rs](#opt-services.nvme-rs.enable).

25.05 is already out, so we shouldn’t edit its release notes.
