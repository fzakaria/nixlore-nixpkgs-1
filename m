From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: systemd leaks file descriptors
Date: Sun, 01 Dec 2024 09:47:30 +0000
Message-ID: <355205.c2509661265@nixpkgs.nixlore.dev>
In-Reply-To: <355205@nixpkgs.nixlore.dev>
References: <355205@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/355205#issuecomment-2509661265
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So bpf is only used when `IPAccounting=yes`. Is there a discrepancy between fedora and nixos here?
