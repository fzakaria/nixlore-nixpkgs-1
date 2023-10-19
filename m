From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] Rainbowcrack: init at 1.8
Date: Thu, 19 Oct 2023 20:54:00 +0000
Message-ID: <261760.c1771691646@nixpkgs.nixlore.dev>
In-Reply-To: <261760@nixpkgs.nixlore.dev>
References: <261760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261760#issuecomment-1771691646
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For some reason, I'm not able to find the `rainbowcrack` package from toplevel `pkgs`.

But even so, I think the `rainbowcrack` derivation should be rewritten to build from source. The prebuilt version is probably dynamically linked against several libraries, and it's unnecessary to patchelf it when we have access to the source code at https://gitlab.com/kalilinux/packages/rainbowcrack.

I see that you're pretty new to nix, so feel free to ask if you're unsure about anything!
