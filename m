From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] anki: 24.06.2 -> 24.06.3, rust 1.80 fix
Date: Tue, 13 Aug 2024 10:56:36 +0000
Message-ID: <333602.c2285961516@nixpkgs.nixlore.dev>
In-Reply-To: <333602@nixpkgs.nixlore.dev>
References: <333602@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333602#issuecomment-2285961516
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, the timing test seems eminently skippable. The Unicode normalization thing worries me because of the different results, but if it’s not because of this update I guess it shouldn’t matter.
