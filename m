From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] zoom-us: use `buildFHSEnv`, update, `xdg-desktop-portal`, minor improvements
Date: Sat, 03 May 2025 20:03:00 +0000
Message-ID: <397036.c2848785118@nixpkgs.nixlore.dev>
In-Reply-To: <397036@nixpkgs.nixlore.dev>
References: <397036@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397036#issuecomment-2848785118
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, I don’t see any harm in keeping the Darwin codepath under the same attrname — it’s a pretty common pattern.

Unless there are actual breakages (e.g. what made you say that the official package is much more reliable?), I think restoring it is ideal.
