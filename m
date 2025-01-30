From: "galderz" <galderz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Clarify support for jdk23 on darwin/aarch64
Date: Thu, 30 Jan 2025 07:13:23 +0000
Message-ID: <377908.c2623685080@nixpkgs.nixlore.dev>
In-Reply-To: <377908@nixpkgs.nixlore.dev>
References: <377908@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/377908#issuecomment-2623685080
X-GitHub-Login: galderz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
[nix-shell:~/1/openjdk-nix]$ nix-shell
these 2 paths will be fetched (173.06 MiB download, 344.96 MiB unpacked):
  /nix/store/7r46mfp7s5ciihd3zxdm6bk47k2xvg0x-set-java-classpath-hook
  /nix/store/mxhnrz7wk1a1z4d3b7l2a7jpd1q6wf3d-zulu-ca-jdk-23.0.0
copying path '/nix/store/7r46mfp7s5ciihd3zxdm6bk47k2xvg0x-set-java-classpath-hook' from 'https://cache.nixos.org'...
copying path '/nix/store/mxhnrz7wk1a1z4d3b7l2a7jpd1q6wf3d-zulu-ca-jdk-23.0.0' from 'https://cache.nixos.org'...

[nix-shell:~/1/openjdk-nix]$ which java
/nix/store/mxhnrz7wk1a1z4d3b7l2a7jpd1q6wf3d-zulu-ca-jdk-23.0.0/bin/java

[nix-shell:~/1/openjdk-nix]$ java --version
openjdk 23 2024-09-17
OpenJDK Runtime Environment Zulu23.28+85-CA (build 23+37)
OpenJDK 64-Bit Server VM Zulu23.28+85-CA (build 23+37, mixed mode, sharing)
```
