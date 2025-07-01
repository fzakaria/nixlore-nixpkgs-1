From: "felixsinger" <felixsinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] virtualbox-guest-modules-mainline: init
Date: Tue, 01 Jul 2025 20:22:33 +0000
Message-ID: <421602.c3025387383@nixpkgs.nixlore.dev>
In-Reply-To: <421602@nixpkgs.nixlore.dev>
References: <421602@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421602#issuecomment-3025387383
X-GitHub-Login: felixsinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Right now this only includes the vboxguest module, but I would like to add the vboxvideo and vboxsf modules as well, but I'm not sure how to build these since `modulePath` seems to work for only one module. I'm not very familiar with the build system of the Linux Kernel, nor with packaging of multiple kernel modules. So I'm looking for some advice on how to build multiple mainline modules and combine them in one package.
