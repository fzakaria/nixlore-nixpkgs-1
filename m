From: "MikeHorn-git" <MikeHorn-git@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] wtf: init at 0.5.7
Date: Thu, 15 May 2025 19:07:07 +0000
Message-ID: <407342.c2884811915@nixpkgs.nixlore.dev>
In-Reply-To: <407342@nixpkgs.nixlore.dev>
References: <407342@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407342#issuecomment-2884811915
X-GitHub-Login: MikeHorn-git
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ```
>        >       |  ^~~~~
>        > In file included from /build/source/src/wtf/pch.h:41:
>        > /build/source/src/wtf/kvm_backend.h:291:26: error: field 'Lapic_' has incomplete type 'kvm_lapic_state'
>        >   291 |   struct kvm_lapic_state Lapic_;
>        >       |                          ^~~~~~
>        > /build/source/src/wtf/kvm_backend.h:291:10: note: forward declaration of 'struct kvm_lapic_state'
>        >   291 |   struct kvm_lapic_state Lapic_;
>        >       |          ^~~~~~~~~~~~~~~
>        > ninja: build stopped: subcommand failed.
>        For full logs, run 'nix log /nix/store/qvqlx5jyzm9y2zghazf8nizbqajk6jb3-wtf-0.5.7.drv'.
> ```
> 
> I guess it does not compile for `aarch64` 🤔

Yes, it's seem so. I modify ```platforms = lib.platforms.all;``` ?
