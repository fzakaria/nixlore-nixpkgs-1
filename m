From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/dump1090-fa: init
Date: Mon, 05 May 2025 14:48:58 +0000
Message-ID: <381375.c2851256235@nixpkgs.nixlore.dev>
In-Reply-To: <381375@nixpkgs.nixlore.dev>
References: <381375@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381375#issuecomment-2851256235
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not able to test this fully, due to only having another SDR (rad1o badge) available, which doesn't seem to get past `hackrf_set_antenna`, but that even happens without running it via the systemd service, as root, so might be a bug with that specific backend or my hardware, and not the fault of this PR.

Other changes LGTM!
