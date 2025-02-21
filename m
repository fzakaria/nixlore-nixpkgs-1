From: "b-rodrigues" <b-rodrigues@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] rstudio: build as electron app, add darwin support
Date: Fri, 21 Feb 2025 13:18:11 +0000
Message-ID: <362637.c2674534178@nixpkgs.nixlore.dev>
In-Reply-To: <362637@nixpkgs.nixlore.dev>
References: <362637@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362637#issuecomment-2674534178
X-GitHub-Login: b-rodrigues
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>Now the only question is: does it build on aarch64-linux. Ofborg seems to get stuck on linux builds currently.
If anyone has an `aarch64-linux` machine, I'd appreciate if they tried building the package.

I'm getting this on my rpi5

```
[nix-shell:~/Documents/nixpkgs]$ rstudio
[25808:0221/141354.206907:FATAL:setuid_sandbox_host.cc(163)] The SUID sandbox helper binary was found, but is not configured correctly. Rather than run without sandboxing I'm aborting now. You need to make sure that /nix/store/w2xhxkwg02hy5494q2vyj48s9qkspid3-electron-33.4.0/libexec/electron/chrome-sandbox is owned by root and has mode 4755.
Trace/breakpoint trap (core dumped)
```
