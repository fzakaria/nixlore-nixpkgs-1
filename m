From: "boomshroom" <boomshroom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: Zelda64Recomp
Date: Sun, 19 May 2024 00:05:16 +0000
Message-ID: <310947.c2119035219@nixpkgs.nixlore.dev>
In-Reply-To: <310947@nixpkgs.nixlore.dev>
References: <310947@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/310947#issuecomment-2119035219
X-GitHub-Login: boomshroom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Zelda64Recomp seems to depend on a matching build from the mm decomp rather than using a raw rom directly (though this seems to be planned to change). Building said rom from the decomp uses a bundled, pre-built ido compiler. It seems to be possible to run the ido compiler through steam-run, but I'm not sure what the best course of action for packaging it would be.
