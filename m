From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] erlang: use nixpkgs zlib, fix darwin
Date: Tue, 24 Dec 2024 23:15:36 +0000
Message-ID: <367981.c2561485851@nixpkgs.nixlore.dev>
In-Reply-To: <367981@nixpkgs.nixlore.dev>
References: <367981@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367981#issuecomment-2561485851
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixed my PR description. I removed the old frameworks as they were doing nothing according to https://github.com/NixOS/nixpkgs/blob/master/doc/stdenv/platform-notes.chapter.md#dealing-with-darwinapple_sdkframeworks-sec-darwin-legacy-frameworks

The fix was actually the zlib devendoring
