From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Documentation: pkgs.nixos
Date: Mon, 11 Dec 2023 09:22:31 +0000
Message-ID: <270294.c1849634001@nixpkgs.nixlore.dev>
In-Reply-To: <270294@nixpkgs.nixlore.dev>
References: <270294@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/270294#issuecomment-1849634001
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's not recursive when NixOS doesn't specify Nixpkgs.
That's a different kind of NixOS that's safe from overlays' unintended side effects and faster to evaluate. Let's be very clear about that.
If they want overlays they can get it from the usual NixOS entrypoint, yes. We can also point that out in the error message.
