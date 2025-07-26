From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] alsa-ucm-conf-asahi: init at 8
Date: Sat, 26 Jul 2025 17:55:24 +0000
Message-ID: <420806.c3122185656@nixpkgs.nixlore.dev>
In-Reply-To: <420806@nixpkgs.nixlore.dev>
References: <420806@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420806#issuecomment-3122185656
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @flokli Have you taken another look at my proposal. I've been using this derivation on my own mba 2020 and sound seems to continue to function as before.

I still don't understand how general consumers like pipewire are supposed to pick up this attribute, without a global overlay.
