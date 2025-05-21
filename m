From: "r-vdp" <r-vdp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] udevCheckHook: guard platform
Date: Wed, 21 May 2025 12:19:43 +0000
Message-ID: <409385.c2897747911@nixpkgs.nixlore.dev>
In-Reply-To: <409385@nixpkgs.nixlore.dev>
References: <409385@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409385#issuecomment-2897747911
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Right, thanks for catching this! Let's get this in quickly.

I am wondering if there is a nicer way that avoids running a loop and invoking `true` for every udev file on darwin, but it's also not the worst solution.

I definitely prefer this over needing conditionals at every usage site.
