From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/doc/manual: init chapter on fhs binaries
Date: Sat, 25 Nov 2023 08:48:40 +0000
Message-ID: <264433.rc1404806475@nixpkgs.nixlore.dev>
In-Reply-To: <264433.rc1393778691@nixpkgs.nixlore.dev>
References: <264433@nixpkgs.nixlore.dev> <264433.rc1393778691@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264433#discussion_r1404806475
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/configuration/fhs.chapter.md b/nixos/doc/manual/configuration/fhs.chapter.md
> @@ -0,0 +1,199 @@
> [...]
> +
> +Nixpkgs also provide tools for composing packages into a merged file tree. It
> +is also possible to present this merged tree to "FHS" programs as overlaid on
> +top of the real file system using the kernel feature called "user namespaces".
> +This can be used to run "FHS" programs on NixOS Cf. [the Nixpkgs
> +manual](https://nixos.org/manual/nixpkgs/unstable/#sec-fhs-environments)
> +
> +## Drivers and kernel modules {#sec-fhs-drivers}

I would rename the headline as this example is exclusive about graphic card stuff. And I am not aware of commonly used other examples. Also GPGPU is no longer just graphics I think it's still a good enough term people will look for if they have this issue.

```suggestion
## Graphics driver libraries {#sec-fhs-graphics-drivers}
```
