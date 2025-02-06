From: "Stzx" <Stzx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] veracrypt: 1.26.18 -> 1.26.20, fix bug with system paths/sudo detection
Date: Thu, 06 Feb 2025 16:30:50 +0000
Message-ID: <377198.c2640342523@nixpkgs.nixlore.dev>
In-Reply-To: <377198@nixpkgs.nixlore.dev>
References: <377198@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377198#issuecomment-2640342523
X-GitHub-Login: Stzx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[1.26.20](https://github.com/veracrypt/VeraCrypt/releases/tag/VeraCrypt_1.26.20) should fix it `fix-active-sudo-session-detection.patch`, suggest changing PR to upgrade while keeping `nix-system-paths.patch`
