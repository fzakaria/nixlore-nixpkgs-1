From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] alphafill: init at 2.1.0; libzeep, date, mrc: init
Date: Thu, 22 Aug 2024 22:14:37 +0000
Message-ID: <328849.rc1727984492@nixpkgs.nixlore.dev>
In-Reply-To: <328849.rc1726717224@nixpkgs.nixlore.dev>
References: <328849@nixpkgs.nixlore.dev> <328849.rc1726717224@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328849#discussion_r1727984492
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/da/date/package.nix b/pkgs/by-name/da/date/package.nix

Given how popular the library appears to be, I'd be fine keeping it as `date`. If you feel that it has to be changed, perhaps `libdate` might work better.
