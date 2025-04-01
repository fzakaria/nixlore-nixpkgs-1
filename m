From: "maralorn" <maralorn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages: when building with js backend, output jsexe directory alongside executable
Date: Tue, 01 Apr 2025 18:37:24 +0000
Message-ID: <383528.c2770365131@nixpkgs.nixlore.dev>
In-Reply-To: <383528@nixpkgs.nixlore.dev>
References: <383528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383528#issuecomment-2770365131
X-GitHub-Login: maralorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, I have been putting of this PR because I don’t get it.^^

The "problem" is that the jsexe directory is missing, I guess? Why do we need it?

Yeah, I think the only way to avoid the mismatch is by reusing an existing blank line for the optionalString.
