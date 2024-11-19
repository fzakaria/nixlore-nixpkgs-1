From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] tuxguitar: fix start script
Date: Tue, 19 Nov 2024 12:42:06 +0000
Message-ID: <357246.r2445350764@nixpkgs.nixlore.dev>
In-Reply-To: <357246@nixpkgs.nixlore.dev>
References: <357246@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357246#pullrequestreview-2445350764
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

`dontWrapGApps = true` should also be set to avoid double wrapping the binary. See https://nixos.org/manual/nixpkgs/stable/#ssec-gnome-common-issues-double-wrapped

And welcome to Nixpkgs!
