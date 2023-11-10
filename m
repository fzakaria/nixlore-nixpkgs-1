From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] plausible, nixos/plausible: Add `listenAddress` option
Date: Fri, 10 Nov 2023 18:07:16 +0000
Message-ID: <266702.rc1389720125@nixpkgs.nixlore.dev>
In-Reply-To: <266702.patch.fc3f56f2febb@nixpkgs.nixlore.dev>
References: <266702@nixpkgs.nixlore.dev> <266702.patch.fc3f56f2febb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266702#discussion_r1389720125
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2311.section.md b/nixos/doc/manual/release-notes/rl-2311.section.md
> @@ -317,6 +317,8 @@
>  
>  - Package `pash` was removed due to being archived upstream. Use `powershell` as an alternative.
>  
> +- The option `services.plausible.releaseCookiePath` has been removed: Plausible does not use any distributed Erlang features, and does not plan to (see [discussion](https://github.com/NixOS/nixpkgs/pull/130297#issuecomment-1805851333)), so NixOS now disable them, and the Erlang cookie becomes unnecessary. You may delete the file that `releaseCookiePath` was set to.

```suggestion
- The option `services.plausible.releaseCookiePath` has been removed: Plausible does not use any distributed Erlang features, and does not plan to (see [discussion](https://github.com/NixOS/nixpkgs/pull/130297#issuecomment-1805851333)), so NixOS now disables them, and the Erlang cookie becomes unnecessary. You may delete the file that `releaseCookiePath` was set to.
```
