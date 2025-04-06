From: "drakon64" <drakon64@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cosmic-comp: remove useXWayland option
Date: Sun, 06 Apr 2025 11:17:48 +0000
Message-ID: <395817.c2781370717@nixpkgs.nixlore.dev>
In-Reply-To: <395817@nixpkgs.nixlore.dev>
References: <395817@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395817#issuecomment-2781370717
X-GitHub-Login: drakon64
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I am not sure what that means? Could you explain?

I guess calling it "PATH pollution" was hyperbolic, so I'll try to explain better:

`cosmic-comp` doesn't require XWayland to be present within the `libcosmic` wrapper and is fine with using it from `$PATH`, so adding it to the wrapper when the COSMIC module is already adding XWayland to `$PATH` seems redundant. The module is also, in its current state, disabling XWayland wrapping anyway.
