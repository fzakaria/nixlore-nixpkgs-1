From: "kanashimia" <kanashimia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: linuxKernel.packages.linux_6_12.digimend
Date: Thu, 10 Apr 2025 06:51:09 +0000
Message-ID: <363873.c2791732657@nixpkgs.nixlore.dev>
In-Reply-To: <363873@nixpkgs.nixlore.dev>
References: <363873@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/363873#issuecomment-2791732657
X-GitHub-Login: kanashimia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@dramforever Tablets that are supported by udev-hid-bpf are not supported by digimend or kernel drivers, and pretty much all drivers supported by digimend are supported in the kernel, the only one that isn't supported is a single tablet by polostar, and it can be ported trivially if anyone actually has it. If you can name any tablet that is supported only by digimend drivers except that one then please do so.
