From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [Backport release-24.11] chromium,chromedriver: 131.0.6778.264 -> 132.0.6834.83, {rust,rustPackages}_1_83: init at 1.83.0
Date: Fri, 17 Jan 2025 16:26:23 +0000
Message-ID: <374107.c2598727360@nixpkgs.nixlore.dev>
In-Reply-To: <374107@nixpkgs.nixlore.dev>
References: <374107@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374107#issuecomment-2598727360
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

aarch64-linux seems broken now: https://hydra.nixos.org/build/285580105
(and the `release-24.11` channel is blocked by that)
