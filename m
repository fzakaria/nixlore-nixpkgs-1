From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/doc/manual: init chapter on fhs binaries
Date: Tue, 31 Oct 2023 00:07:32 +0000
Message-ID: <264433.rc1376918446@nixpkgs.nixlore.dev>
In-Reply-To: <264433.patch.48dbb2ae90be@nixpkgs.nixlore.dev>
References: <264433@nixpkgs.nixlore.dev> <264433.patch.48dbb2ae90be@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264433#discussion_r1376918446
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/configuration/fhs.chapter.md b/nixos/doc/manual/configuration/fhs.chapter.md
> @@ -0,0 +1,199 @@
> [...]
> +
> +## Simulating an "FHS" environment {#sec-fhs-containers}
> +
> +Nixpkgs also provide tools for composing packages into a merged file tree. It
> +is also possible to present this merged tree to "FHS" programs as overlaid on
> +top of the real file system using the kernel feature called "user namespaces".
> +This can be used to run "FHS" programs on NixOS Cf. [the Nixpkgs
> +manual](https://nixos.org/manual/nixpkgs/unstable/#sec-fhs-environments)

```suggestion
This can be used to run "FHS" programs on NixOS. Cf. [the Nixpkgs
manual](https://nixos.org/manual/nixpkgs/unstable/#sec-fhs-environments).
```
