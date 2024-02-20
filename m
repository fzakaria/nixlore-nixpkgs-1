From: "Mathnerd314" <Mathnerd314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] noto-fonts: clean up file names
Date: Tue, 20 Feb 2024 00:34:50 +0000
Message-ID: <290000.c1953315032@nixpkgs.nixlore.dev>
In-Reply-To: <290000@nixpkgs.nixlore.dev>
References: <290000@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290000#issuecomment-1953315032
X-GitHub-Login: Mathnerd314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh I see, so the issue is that the build script nixpkgs-unstable is broken (at least, it uses the old variable-ttf directory - if Google had deleted that directory, then there would have actually been an error). Maybe add some form of testing then, like that all the font files in the repo are either packaged or have a valid reason to be ignored.
