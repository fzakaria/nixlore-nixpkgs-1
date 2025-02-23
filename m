From: "shishkin" <shishkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/vaultwarden: systemd hardening breaks sendmail integration
Date: Sun, 23 Feb 2025 15:19:10 +0000
Message-ID: <384535.c2676919198@nixpkgs.nixlore.dev>
In-Reply-To: <384535@nixpkgs.nixlore.dev>
References: <384535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/384535#issuecomment-2676919198
X-GitHub-Login: shishkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've also found similar issues in other modules that got impacted after hardening systemd units: https://github.com/NixOS/nixpkgs/issues/255691, https://github.com/NixOS/nixpkgs/issues/156480, https://github.com/NixOS/nixpkgs/issues/103446, https://github.com/NixOS/nixpkgs/issues/90248
