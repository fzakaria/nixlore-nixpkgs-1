From: "flip-rossi" <flip-rossi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mopidy-spotify: 5.0.0a2 -> 5.0.0a3
Date: Fri, 17 Jan 2025 11:24:12 +0000
Message-ID: <370521.c2598148094@nixpkgs.nixlore.dev>
In-Reply-To: <370521@nixpkgs.nixlore.dev>
References: <370521@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370521#issuecomment-2598148094
X-GitHub-Login: flip-rossi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just tested in my Mopidy setup (alongside Mopidy's YouTube and Iris extensions) and everything works as expected!

Spotify has removed its "`username`,`password`" API (which is what mopidy-spotify v5.0.0a2 uses) in favor of "`client_id`,`client_secret`" (used by v5.0.0a3), so this update is needed for the package to be functional.
