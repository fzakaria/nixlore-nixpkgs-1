From: "Prince213" <Prince213@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nixos/dovecot: 2.3.21.1 -> 2.4.0
Date: Mon, 09 Feb 2026 07:16:55 +0000
Message-ID: <388463.rc2780994890@nixpkgs.nixlore.dev>
In-Reply-To: <388463.patch.cdfecf59dfd6@nixpkgs.nixlore.dev>
References: <388463@nixpkgs.nixlore.dev> <388463.patch.cdfecf59dfd6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388463#discussion_r2780994890
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/do/dovecot_exporter/2_3.nix b/pkgs/by-name/do/dovecot_exporter/2_3.nix

Do we need this separate package?  If not we can put these lines in all-packages.nix, or override dovecot_exporter when needed.
