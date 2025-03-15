From: "leona-ya" <leona-ya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/flashprog: Enable depending NixOS modules
Date: Sat, 15 Mar 2025 23:03:20 +0000
Message-ID: <389346.c2727045794@nixpkgs.nixlore.dev>
In-Reply-To: <389346@nixpkgs.nixlore.dev>
References: <389346@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389346#issuecomment-2727045794
X-GitHub-Login: leona-ya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> flashprog uses the libraries libjaylink and libftdi as you can see. So in order to use the hardware without being root it's needed to enable the udev rules, which is what I think an user expects when they enable the flashprog module.

that’s not mentioned anywhere visible and already requires some more understanding what each of the modules do. It would very much help to include such reasoning in a commit message (and therefore in the PR).

> Why is that? Please state a reason

I’m not happy with breaking the use case of people using `flashprog` (even maybe on a non-nixos system or for people on nixos not using the module) in a very subtle way that would be annoying to debug. I don’t feel qualified to make a final decision here. I’m also not using this software in any way.
