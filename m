From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "dbus: Switch default implementation to broker"
Date: Mon, 29 Apr 2024 10:54:30 +0000
Message-ID: <305273.c2082417759@nixpkgs.nixlore.dev>
In-Reply-To: <305273@nixpkgs.nixlore.dev>
References: <305273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305273#issuecomment-2082417759
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Dynamic users being halfway broken, as reported in https://github.com/NixOS/nixpkgs/issues/297756 is pretty bad.

The original PR didn't notify me or any other systemd maintainer either.
I consider this a blocker for the release.

Reverting is cheap, especially if we know this breaks users on unstable currently.
