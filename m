From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doppler: fix build failure with shell completion
Date: Sun, 14 Jul 2024 20:09:45 +0000
Message-ID: <326008.r2176709810@nixpkgs.nixlore.dev>
In-Reply-To: <326008@nixpkgs.nixlore.dev>
References: <326008@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326008#pullrequestreview-2176709810
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

I don't think my earlier comment was addressed yet (or I'm looking at the wrong thing): `mv $out/bin/cli $out/bin/doppler` should be a separate string before the optional string.
