From: "arunoruto" <arunoruto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: copilot-language-server-fhs: Can't build on darwin
Date: Wed, 18 Jun 2025 11:33:39 +0000
Message-ID: <408666.c2983824224@nixpkgs.nixlore.dev>
In-Reply-To: <408666@nixpkgs.nixlore.dev>
References: <408666@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/408666#issuecomment-2983824224
X-GitHub-Login: arunoruto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Any news about that [@arunoruto](https://github.com/arunoruto)?

Sorry, forgot about this..
I just did some side digging regarding darwin stuff, since I don't have an apple machine myself. Seems like FHS isn't supported on darwin platforms, only on linux according to this discussion: https://discourse.nixos.org/t/buildfhsuserenv-not-supported-on-aarch64-darwin/22490?u=n8henrie

I will then take out darwin related stuff out of the FHS and maybe the normal package, without `-fhs`, can be used for darwin systems? Or I can point to the default package if darwin is being used...

I will have to research if it is better to make the package maintainer take care of handling system related stuff, or should it be backed in the package itself...
