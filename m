From: "adamnejm" <adamnejm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: messages about fd8 and fd9 leaking during stage 1
Date: Fri, 18 Oct 2024 05:30:42 +0000
Message-ID: <342082.c2421436695@nixpkgs.nixlore.dev>
In-Reply-To: <342082@nixpkgs.nixlore.dev>
References: <342082@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/342082#issuecomment-2421436695
X-GitHub-Login: adamnejm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What are the security implications of this?

I'm using disk encryption setup configured by the default _NixOS 24.05_ installer, which I 
believe is similar to [LVM on LUKS](https://wiki.archlinux.org/title/Dm-crypt/Encrypting_an_entire_system#LVM_on_LUKS) and this warning is worrying.
