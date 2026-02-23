From: "schnusch" <schnusch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: MPV: does not check for userscripts from `/etc/mpv/scripts/`
Date: Mon, 23 Feb 2026 20:50:41 +0000
Message-ID: <397333.c3947266458@nixpkgs.nixlore.dev>
In-Reply-To: <397333@nixpkgs.nixlore.dev>
References: <397333@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/397333#issuecomment-3947266458
X-GitHub-Login: schnusch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This seems to be solved in [mpv 0.41](https://github.com/mpv-player/mpv/commit/41f6a645068483470267271e1d09966ca3b9f413#diff-47f65c6ffc9837b14c82867d688ae7f7f0729173f6f9d92b29da3dee44ebdae2R97-R98):

> - `encoding-profiles.conf` is no longer installed by default into the system configuration directory and is instead installed in the data directory

[`/nix/store/7z9qfakil3djq2dikdgnic5hps8fd3j9-mpv-0.41.0/etc`](https://github.com/NixOS/nixpkgs/pull/473235) no longer exists.
