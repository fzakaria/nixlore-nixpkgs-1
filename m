From: "kjeremy" <kjeremy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: open-vm-tools: missing lib
Date: Mon, 16 Dec 2024 15:09:49 +0000
Message-ID: <365587.c2545882244@nixpkgs.nixlore.dev>
In-Reply-To: <365587@nixpkgs.nixlore.dev>
References: <365587@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/365587#issuecomment-2545882244
X-GitHub-Login: kjeremy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> compiles without PAM support (disables vgauth)
>
> https://github.com/vmware/open-vm-tools/blob/739c5a2f4bfd4cdda491e6a6f6869d88c0bd6972/open-vm-tools/configure.ac#L641

The line above that specified that the default is true (`[with_pam=yes])`) and pam is included in the `buildInputs` here https://github.com/NixOS/nixpkgs/blob/master/pkgs/by-name/op/open-vm-tools/package.nix#L79
