From: "mayersj1" <mayersj1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: carapace
Date: Sun, 21 Apr 2024 14:29:49 +0000
Message-ID: <305607.c2068065214@nixpkgs.nixlore.dev>
In-Reply-To: <305607@nixpkgs.nixlore.dev>
References: <305607@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/305607#issuecomment-2068065214
X-GitHub-Login: mayersj1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, that built successfully. In the result/bin directory there is a carapace 1.0.1 that I’m able to execute without error.

So where does that leave us?  I just tried the home-manager switch again and still showing the same error regarding conmon.

How can I determine what is attempting to build this derivation?

Thanks,

Steve Mayer
***@***.***

On 20 Apr 2024, at 20:36, Keanu Ashwell wrote:

> nix build github:nixos/nixpkgs/nixpkgs-unstable#carapace
