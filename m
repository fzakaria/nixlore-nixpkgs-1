From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fanctrl: init at 1.0.3; add nixos module
Date: Tue, 18 Mar 2025 12:33:33 +0000
Message-ID: <388514.rc2000946544@nixpkgs.nixlore.dev>
In-Reply-To: <388514@nixpkgs.nixlore.dev>
References: <388514@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388514#discussion_r2000946544
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2505.section.md b/nixos/doc/manual/release-notes/rl-2505.section.md
> @@ -185,6 +185,8 @@
>  
>  - [Rebuilderd](https://github.com/kpcyrd/rebuilderd) an independent verification of binary packages - Reproducible Builds. Available as [services.rebuilderd](#opt-services.rebuilderd.enable).
>  
> +- [fw-fanctrl](https://github.com/TamtamHero/fw-fanctrl) A simple systemd service to better control Framework Laptop's fan(s). Available as [hardware.fw-fanctrl](options.html#opt-hardware.fw-fanctrl.enable).

```suggestion
- [fw-fanctrl](https://github.com/TamtamHero/fw-fanctrl) a simple systemd service to better control Framework Laptop's fan(s). Available as [hardware.fw-fanctrl](options.html#opt-hardware.fw-fanctrl.enable).
```
