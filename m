From: "nullcubee" <nullcubee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/lemurs: init
Date: Mon, 28 Apr 2025 21:55:39 +0000
Message-ID: <329496.r2800795593@nixpkgs.nixlore.dev>
In-Reply-To: <329496@nixpkgs.nixlore.dev>
References: <329496@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329496#pullrequestreview-2800795593
X-GitHub-Login: nullcubee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks good, couple notes, I'd like to potentially see a couple options declared in the module, something like [ttyLogin](https://github.com/nullcubee/lemurs/blob/c1c2da00c147d46823b24ba597f5048bd238a0fc/extra/nixosModule.nix#L76-L83), as well as something for `focus_behavior`, or `username_field.remember`, but this is not strictly necessary.

I think a test for wayland and xorg sessions should be made as well, since lemurs can work for logging into tty but will fail for a graphical session as shown during testing for it on nixos. I can write one up if that's desired.

I would also like to be added as a maintainer for the module/test as well.

Thanks!
