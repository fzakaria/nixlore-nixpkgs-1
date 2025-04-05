From: "alexfmpe" <alexfmpe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages: when building with js backend, output jsexe directory alongside executable
Date: Sat, 05 Apr 2025 14:37:20 +0000
Message-ID: <383528.c2780766280@nixpkgs.nixlore.dev>
In-Reply-To: <383528@nixpkgs.nixlore.dev>
References: <383528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383528#issuecomment-2780766280
X-GitHub-Login: alexfmpe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I never used intermediates myself, only learned about the flag when snooping around trying to find where all the jsexe went. I wouldn't say it interferes as much as, no point copying over the jsexe from the intermediates if they'll be present there anyway, hence the symlink instead in that case.
Mind you, it's possible the jsexe should always be treated as output rather than intermediates, which I think would simplify this PR, but I was trying to not break existing things I don't understand.
