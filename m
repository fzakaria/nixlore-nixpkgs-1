From: "sund3RRR" <sund3RRR@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] collision: 3.6.0 -> 3.8.0
Date: Sat, 20 Apr 2024 06:54:40 +0000
Message-ID: <282286.c2067581347@nixpkgs.nixlore.dev>
In-Reply-To: <282286@nixpkgs.nixlore.dev>
References: <282286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/282286#issuecomment-2067581347
X-GitHub-Login: sund3RRR
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay, that's fixed now.
Collision updated to 3.7.1. Unfortunately, I can't upgrade to 3.8.0 version. due to `Adw::AboutDialog`, which was added in libadwaita 1.5, but the current version in nixpkgs is 1.4.4.
Added nautilus extension so you can install `gnome.nautilus-python` system-wide and `Check hashes` will appear automatically.
