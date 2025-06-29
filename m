From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/installer: enable networkmanager by default
Date: Sun, 29 Jun 2025 05:41:41 +0000
Message-ID: <420923.r2969087171@nixpkgs.nixlore.dev>
In-Reply-To: <420923@nixpkgs.nixlore.dev>
References: <420923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420923#pullrequestreview-2969087171
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We need to somehow coordinate a corresponding change with the calamares installer to make sure it also generates this in `configuration.nix`. It only uses `nixos-generate-config` for `hardware-configuration.nix`.
