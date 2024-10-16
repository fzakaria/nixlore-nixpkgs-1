From: "Enzime" <Enzime@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos: add `system.build.toplevelFor.<system>`
Date: Wed, 16 Oct 2024 06:31:40 +0000
Message-ID: <347549.c2415845305@nixpkgs.nixlore.dev>
In-Reply-To: <347549@nixpkgs.nixlore.dev>
References: <347549@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347549#issuecomment-2415845305
X-GitHub-Login: Enzime
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Another usecase I was thinking of was easily running NixOS (originally `x86_64-linux` configurations) VMs on `aarch64-darwin`, with the VMs running with `hostPlatform = "aarch64-linux"` and then `virtualisation.host.pkgs` instantiated with `hostPlatform = "aarch64-darwin"`
