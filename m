From: "jadewilk" <jadewilk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] navidrome: create music folder with systemd.tmpfiles
Date: Wed, 11 Jun 2025 06:01:56 +0000
Message-ID: <385295.c2961357171@nixpkgs.nixlore.dev>
In-Reply-To: <385295@nixpkgs.nixlore.dev>
References: <385295@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385295#issuecomment-2961357171
X-GitHub-Login: jadewilk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes I am using `settings.MusicFolder` (don't know how else i could be setting it?). It works if I add the `ReadOnlyPaths`. Only other thing I imagine it could be is if systemd changed something in a recent release.
