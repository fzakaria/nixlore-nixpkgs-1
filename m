From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] plasma5Packages.kimageformats: temporarily disable libavif support
Date: Mon, 14 Jul 2025 07:35:26 +0000
Message-ID: <425017.c3068162558@nixpkgs.nixlore.dev>
In-Reply-To: <425017@nixpkgs.nixlore.dev>
References: <425017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425017#issuecomment-3068162558
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm afraid I see no easy way of finding out _why_ this is a channel blocker (via which dependency chain), but Hydra says so:
https://hydra.nixos.org/build/302773253#tabs-summary
