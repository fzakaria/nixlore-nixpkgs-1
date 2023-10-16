From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] catfish: fix double wrapping resulting in wrong StartupWMClass
Date: Mon, 16 Oct 2023 08:50:09 +0000
Message-ID: <261331.c1764016223@nixpkgs.nixlore.dev>
In-Reply-To: <261331@nixpkgs.nixlore.dev>
References: <261331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261331#issuecomment-1764016223
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I feel like the problem here will be this is double wrapped (which should be the case if you see e.g. `./result/bin/..catfish-wrapped-wrapped`), have you tried adding the following instead:

https://github.com/NixOS/nixpkgs/blob/68cf34ed01d8ccd9e8cad6be56efd74e1bab537b/pkgs/desktops/gnome/misc/gnome-tweaks/default.nix#L65-L69

(I would expect this to work)
