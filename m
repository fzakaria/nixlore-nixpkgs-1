From: "me-and" <me-and@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/hyperv-guest: drop fb_hyperv in favor of drm_hyperv
Date: Thu, 16 Jan 2025 16:28:00 +0000
Message-ID: <372743.c2596174861@nixpkgs.nixlore.dev>
In-Reply-To: <372743@nixpkgs.nixlore.dev>
References: <372743@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372743#issuecomment-2596174861
X-GitHub-Login: me-and
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've just built `fixed-kernel-6_12` at https://github.com/me-and/nixpkgs-372703-testing, which I believe should create a Hyper-V image using the 6.12 kernel – certainly `uname -a` from a tty reports that – but with that image, I still hit the no-GUI-after-initial-login problem two times out of two tests :(
