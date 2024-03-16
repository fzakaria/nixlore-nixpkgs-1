From: "niklaskorz" <niklaskorz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mautrix-signal: 0.5.0 -> 0.5.1
Date: Sat, 16 Mar 2024 13:54:13 +0000
Message-ID: <296414.rc1527176954@nixpkgs.nixlore.dev>
In-Reply-To: <296414.patch.f37b820e7f2c@nixpkgs.nixlore.dev>
References: <296414@nixpkgs.nixlore.dev> <296414.patch.f37b820e7f2c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296414#discussion_r1527176954
X-GitHub-Login: niklaskorz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/mautrix-signal/default.nix b/pkgs/servers/mautrix-signal/default.nix
> @@ -18,7 +18,7 @@ buildGoModule rec {
>      libsignal-ffi

must be updated to v0.41.0
