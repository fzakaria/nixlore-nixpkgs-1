From: "henrispriet" <henrispriet@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: styluslabs-write: fails to launch on x86_64-linux
Date: Tue, 17 Jun 2025 14:16:55 +0000
Message-ID: <416488.c2980564820@nixpkgs.nixlore.dev>
In-Reply-To: <416488@nixpkgs.nixlore.dev>
References: <416488@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/416488#issuecomment-2980564820
X-GitHub-Login: henrispriet
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So the previous working version of nixpkgs was `NixOS, 25.05 (Warbler), 25.05.20250513.adaa24f`. When I

1. reset `flake.lock` to that version
2. rebuild switch
3. reboot

The program launches fine again. The restart is really necessary. But then when I

1. reset `flake.lock` to the newer version (`NixOS, 25.11 (Xantusia), 25.11.20250607.3e3afe5
`)
2. rebuild switch

It still launches, but as soon as i reboot, I get the segmentation fault again :/.
