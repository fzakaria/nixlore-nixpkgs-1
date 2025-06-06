From: "woffs" <woffs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: recoll: illegal instruction on Intel i3
Date: Fri, 06 Jun 2025 16:56:41 +0000
Message-ID: <414499.c2949875128@nixpkgs.nixlore.dev>
In-Reply-To: <414499@nixpkgs.nixlore.dev>
References: <414499@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/414499#issuecomment-2949875128
X-GitHub-Login: woffs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Hi @woffs can you test if https://github.com/NixOS/nixpkgs/pull/414547 
> works for you?

Thank you, yes, with the patch applied to nixos-unstable the build result 
does not crash. 🎉 I hope that it does not matter where the package gets 
build (on hydra or on the local i3).
