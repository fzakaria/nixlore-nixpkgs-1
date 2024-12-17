From: "acmelabrat" <acmelabrat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: VirtualBox breaks with kernel 6.12
Date: Tue, 17 Dec 2024 16:24:46 +0000
Message-ID: <363887.c2548941436@nixpkgs.nixlore.dev>
In-Reply-To: <363887@nixpkgs.nixlore.dev>
References: <363887@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/363887#issuecomment-2548941436
X-GitHub-Login: acmelabrat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Would `virtualisation.virtualbox.host.enableKvm = true;` help?

Not a real solution, however it's interesting. The caveat is that the performance is likely that of KVM which is not good for Windows guests. I am going to give it a try nonetheless.

Edit: Performance is actually not bad at all and surprisingly better than on KVM. Maybe I am actually replacing it with this. The only thing that is a bit annoying is that it is not cached and needs a recompile, but that is an implementation detail.
