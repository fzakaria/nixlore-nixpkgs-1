From: "r-vdp" <r-vdp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/test-driver: add backdoor based on systemd-ssh-proxy & AF_VSOCK
Date: Mon, 12 May 2025 13:24:49 +0000
Message-ID: <392030.c2872567952@nixpkgs.nixlore.dev>
In-Reply-To: <392030@nixpkgs.nixlore.dev>
References: <392030@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392030#issuecomment-2872567952
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah ok, yeah I think that it's OK then, but indeed it's confusing if you're not aware of this, since the error message is not very obvious.

Maybe there's a way to detect that a test has this backdoor enabled and is being run non-interactively, so that we can print a clearer error message to explain what's going on. Or we could ignore this option for non-interactive builds, so that it just gets ignored in that case.
