From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Unable to remove Open WebUI due to read-only systemd symlink in NixOS
Date: Tue, 11 Aug 2026 01:16:04 +0000
Message-ID: <386171.c5247914627@nixpkgs.nixlore.dev>
In-Reply-To: <386171@nixpkgs.nixlore.dev>
References: <386171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/386171#issuecomment-5247914627
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just remove it from your config and delete all old generations with sudo nix-collect-garbage -d and then to nix-store --gc
