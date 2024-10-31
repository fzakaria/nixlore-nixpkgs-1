From: "yu-re-ka" <yu-re-ka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [staging-next] tree-wide: switch initrd generators back to gnu cpio
Date: Thu, 31 Oct 2024 00:18:46 +0000
Message-ID: <352498.c2448722472@nixpkgs.nixlore.dev>
In-Reply-To: <352498@nixpkgs.nixlore.dev>
References: <352498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352498#issuecomment-2448722472
X-GitHub-Login: yu-re-ka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Weird amd-ucode is failing

> ```
> > cpio: kernel/x86/microcode/AuthenticAMD.bin
> > : Cannot stat: No such file or directory
> For full logs, run 'nix log /nix/store/hksawd791ssz078w1m44apnyv5hiqypz-amd-ucode-20241017.drv'.
