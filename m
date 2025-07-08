From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add soapy remote service
Date: Tue, 08 Jul 2025 14:01:31 +0000
Message-ID: <422724.rc2192621713@nixpkgs.nixlore.dev>
In-Reply-To: <422724.patch.29be77b951ad@nixpkgs.nixlore.dev>
References: <422724@nixpkgs.nixlore.dev> <422724.patch.29be77b951ad@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422724#discussion_r2192621713
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2511.section.md b/nixos/doc/manual/release-notes/rl-2511.section.md
> @@ -30,6 +30,8 @@
>  - [LACT](https://github.com/ilya-zlobintsev/LACT), a GPU monitoring and configuration tool, can now be enabled through [services.lact.enable](#opt-services.lact.enable).
>    Note that for LACT to work properly on AMD GPU systems, you need to enable [hardware.amdgpu.overdrive.enable](#opt-hardware.amdgpu.overdrive.enable).
>  
> +- [SoapyRemote](https://github.com/pothosware/SoapyRemote), a Server for streaming SDR data over the Network

```suggestion
- [SoapyRemote](https://github.com/pothosware/SoapyRemote), a server for streaming SDR data over the network
```
