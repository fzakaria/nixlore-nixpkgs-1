From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] alsa-ucm-conf-asahi: init at 8
Date: Sat, 26 Jul 2025 22:44:23 +0000
Message-ID: <420806.c3123481468@nixpkgs.nixlore.dev>
In-Reply-To: <420806@nixpkgs.nixlore.dev>
References: <420806@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420806#issuecomment-3123481468
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Now I get this, we want to keep setting via `ALSA_CONFIG_UCM2`, but instead of overriding the old `alsa-ucm-conf` derivation, we do a `symlinkJoin`. Ok.
