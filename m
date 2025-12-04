From: "tomfitzhenry" <tomfitzhenry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/sshd: add generateHostKeys setting
Date: Thu, 04 Dec 2025 11:25:58 +0000
Message-ID: <418136.rc2588664241@nixpkgs.nixlore.dev>
In-Reply-To: <418136.r3539500593@nixpkgs.nixlore.dev>
References: <418136@nixpkgs.nixlore.dev> <418136.r3539500593@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418136#discussion_r2588664241
X-GitHub-Login: tomfitzhenry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2511.section.md b/nixos/doc/manual/release-notes/rl-2511.section.md
> @@ -474,3 +474,5 @@ and [release notes for v18](https://goteleport.com/docs/changelog/#1800-070325).
>  - `prl-tools` has been moved out of `linuxPackages` because Parallels Guest Tools become driverless since 26.1.0.
>  
>  - `services.opentelemetry-collector` has a new option `validateConfigFile` option that checks the configuration file during build. It is enabled by default if the configuration file is in the Nix store.
> +
> +- `services.openssh` now supports generating host SSH keys by setting `services.openssh.generateHostKeys = true` while leaving `services.openssh.enable` disabled.  This is particularly useful for systems that have no need of an SSH daemon but want SSH host keys for other purposes such as using agenix or sops-nix.

This text LGTM, but should now be in rl-2605. Sorry no one got around to reviewing the PR before 25.11 :/
