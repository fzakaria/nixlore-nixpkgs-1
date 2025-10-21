From: "bouk" <bouk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/opentelemetry-collector: validate config
Date: Tue, 21 Oct 2025 17:37:18 +0000
Message-ID: <392701.rc2449168080@nixpkgs.nixlore.dev>
In-Reply-To: <392701.rc2448767339@nixpkgs.nixlore.dev>
References: <392701@nixpkgs.nixlore.dev> <392701.rc2448767339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392701#discussion_r2449168080
X-GitHub-Login: bouk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2511.section.md b/nixos/doc/manual/release-notes/rl-2511.section.md
> @@ -435,3 +435,5 @@
>  - The `open-webui` package's postgres support have been moved to optional dependencies to comply with upstream changes in 0.6.26.
>  
>  - `prl-tools` has been moved out of `linuxPackages` because Parallels Guest Tools become driverless since 26.1.0.
> +
> +- `services.opentelemetry-collector` has a new option `validateConfigFile` option that checks the configuration file during build. It is enabled by default if the configuration file is in the Nix store.

Ah thanks I'll take note next time
