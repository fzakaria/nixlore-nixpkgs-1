From: "tobim" <tobim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libcanberra: add withSystemd option
Date: Sat, 10 May 2025 12:21:29 +0000
Message-ID: <405587.r2830770001@nixpkgs.nixlore.dev>
In-Reply-To: <405587@nixpkgs.nixlore.dev>
References: <405587@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405587#pullrequestreview-2830770001
X-GitHub-Login: tobim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Afaiu this integration is only for systemd unit files.
Can we instead set ` --with-systemdsystemunitdir` on platforms that have systemd to a dedicated output?
