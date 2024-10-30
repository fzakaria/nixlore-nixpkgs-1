From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] {jd-gui,jd-cli}: drop
Date: Wed, 30 Oct 2024 19:32:08 +0000
Message-ID: <352422.rc1823264674@nixpkgs.nixlore.dev>
In-Reply-To: <352422.patch.3c616cd90622@nixpkgs.nixlore.dev>
References: <352422@nixpkgs.nixlore.dev> <352422.patch.3c616cd90622@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352422#discussion_r1823264674
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2411.section.md b/nixos/doc/manual/release-notes/rl-2411.section.md
> @@ -566,6 +566,12 @@
>  
>  - The `services.patroni.raft` option has been removed, as Raft has been [deprecated by upstream since 3.0.0](https://github.com/patroni/patroni/blob/master/docs/releases.rst#version-300)
>  
> +- The `jd-cli` package was removed due to an inactive upstream and a dependency on the end-of-life Gradle 6.

No Gradle dependency here. It’s the dependency on the JCenter repository that was shut down.
