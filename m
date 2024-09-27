From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rss-bridge: Remove pkg patch, adapt nixos service
Date: Fri, 27 Sep 2024 14:59:28 +0000
Message-ID: <331295.rc1778759560@nixpkgs.nixlore.dev>
In-Reply-To: <331295.patch.aa0fc3e8b872@nixpkgs.nixlore.dev>
References: <331295@nixpkgs.nixlore.dev> <331295.patch.aa0fc3e8b872@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331295#discussion_r1778759560
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2411.section.md b/nixos/doc/manual/release-notes/rl-2411.section.md
> @@ -305,6 +305,9 @@
>  - `ffmpeg_5` has been removed. Please use the unversioned `ffmpeg`,
>    pin a newer version, or if necessary pin `ffmpeg_4` for compatibility.
>  
> +- The `rss-bridge` service drops the support to load a configuration file from `${config.services.rss-bridge.dataDir}/config.ini.php`.
> +  Consider using the `config.services.rss-bridge.config` option instead.

```suggestion
- The `rss-bridge` service drops the support to load a configuration file from `${config.services.rss-bridge.dataDir}/config.ini.php`.
  Consider using the `services.rss-bridge.config` option instead.
```
