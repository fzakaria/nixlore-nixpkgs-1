From: "alexfmpe" <alexfmpe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages: when building with js backend, output jsexe directory alongside executable
Date: Sat, 05 Apr 2025 18:21:33 +0000
Message-ID: <383528.c2781029080@nixpkgs.nixlore.dev>
In-Reply-To: <383528@nixpkgs.nixlore.dev>
References: <383528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383528#issuecomment-2781029080
X-GitHub-Login: alexfmpe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not sure how often this bit is updated. If it will mass rebuild, maybe we can at least make it so it's the last such one from `installPhase` with some `Text.unlines . filter (not . Text.null . Text.strip) . Text.lines` util helper ?
