From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] CONTRIBUTING.md: Sandboxing is enabled by default on Linux
Date: Sun, 11 Feb 2024 23:09:55 +0000
Message-ID: <287597.rc1485684835@nixpkgs.nixlore.dev>
In-Reply-To: <287597.patch.6ef8838dcf19@nixpkgs.nixlore.dev>
References: <287597@nixpkgs.nixlore.dev> <287597.patch.6ef8838dcf19@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287597#discussion_r1485684835
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/CONTRIBUTING.md b/CONTRIBUTING.md
> @@ -129,19 +129,9 @@ When a PR is created, it will be pre-populated with some checkboxes detailed bel
> [...]
> -- **Globally enable sandboxing on NixOS**: add the following to `configuration.nix`
> -
> -  ```nix
> -  nix.settings.sandbox = true;
> -  ```
> -
> -- **Globally enable sandboxing on non-NixOS platforms**: add the following to: `/etc/nix/nix.conf`
> +If you are on Linux, sandboxing is enabled by default. On other platforms, you should enable sandboxing **before** building the package by adding the following to: `/etc/nix/nix.conf`:

```suggestion
Please enable sandboxing **before** building the package by adding the following to: `/etc/nix/nix.conf`:
```
