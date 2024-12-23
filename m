From: "pwaller" <pwaller@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cc-wrapper, bintools-wrapper: Improve hooks that run before invocation
Date: Mon, 23 Dec 2024 08:02:21 +0000
Message-ID: <366960.c2559109909@nixpkgs.nixlore.dev>
In-Reply-To: <366960@nixpkgs.nixlore.dev>
References: <366960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366960#issuecomment-2559109909
X-GitHub-Login: pwaller
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

/cc @RossComputerGuy @philiptaron @emilazy (hope you don't mind the ping). I think this change is an obvious small source transformation, though it incurs a stdenv rebuild so has not received much testing.

Slightly unfortunate to end up with two hooks for the linker wrapper; I opted not to remove the old one to retain backwards compatibility for now.
