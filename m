From: "qtdyn" <qtdyn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] {jd-gui,jd-cli}: drop
Date: Wed, 30 Oct 2024 18:08:39 +0000
Message-ID: <352422.rc1823154400@nixpkgs.nixlore.dev>
In-Reply-To: <352422.patch.3c616cd90622@nixpkgs.nixlore.dev>
References: <352422@nixpkgs.nixlore.dev> <352422.patch.3c616cd90622@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352422#discussion_r1823154400
X-GitHub-Login: qtdyn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2411.section.md b/nixos/doc/manual/release-notes/rl-2411.section.md
> @@ -566,6 +566,10 @@
>  
>  - The `services.patroni.raft` option has been removed, as Raft has been [deprecated by upstream since 3.0.0](https://github.com/patroni/patroni/blob/master/docs/releases.rst#version-300)
>  
> +- The `jd-gui` package was removed due to an inactive upstream and a dependency on the end-of-life Gradle 6.
> +  Java decompilers already packaged in Nixpkgs include `jd-cli`, `cfr`,

Only `bytecode-viewer` looks like it's a complete alternative, providing a GUI, others seem to only provide a cli interface, maybe this can be specified?
