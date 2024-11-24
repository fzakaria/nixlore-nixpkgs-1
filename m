From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qt5.qtwebengine: Fix build on darwin
Date: Sun, 24 Nov 2024 07:20:14 +0000
Message-ID: <358601.c2495850161@nixpkgs.nixlore.dev>
In-Reply-To: <358601@nixpkgs.nixlore.dev>
References: <358601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358601#issuecomment-2495850161
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, I feel like the alternative is that we end up having to set it `knownVulnerabilities` a month after 25.05 release, which is all the same blast but with far more pain. Do we expect that a significant number of users will migrate off it within the next half a year?
