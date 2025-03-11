From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] docker-color-output: init at 2.5.1
Date: Tue, 11 Mar 2025 13:37:19 +0000
Message-ID: <384824.rc1989297902@nixpkgs.nixlore.dev>
In-Reply-To: <384824.r2674570609@nixpkgs.nixlore.dev>
References: <384824@nixpkgs.nixlore.dev> <384824.r2674570609@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384824#discussion_r1989297902
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2505.section.md b/nixos/doc/manual/release-notes/rl-2505.section.md
> @@ -127,6 +127,8 @@
>  
>  - [waagent](https://github.com/Azure/WALinuxAgent), the Microsoft Azure Linux Agent (waagent) manages Linux provisioning and VM interaction with the Azure Fabric Controller. Available with [services.waagent](options.html#opt-services.waagent.enable).
>  
> +- [docker-color-output](https://github.com/devemio/docker-color-output), a utility to add color to the `docker` command.
> +

As you are adding a package, you don't need to create an entry in the release notes.
