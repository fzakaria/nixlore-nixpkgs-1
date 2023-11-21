From: "TheBrainScrambler" <TheBrainScrambler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] normcap: refactor, wrap with runtime inputs, enable checks, add maintainer
Date: Tue, 21 Nov 2023 17:18:38 +0000
Message-ID: <268840.c1821340648@nixpkgs.nixlore.dev>
In-Reply-To: <268840@nixpkgs.nixlore.dev>
References: <268840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268840#issuecomment-1821340648
X-GitHub-Login: TheBrainScrambler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A few questions:
- why did you move `tesseract4` and `leptonica` from the `propagatedBuildInputs` to putting it in the wrapper ?
- why `rev = "refs/tags/v${version}";` ? Why not just `"v${version}"` ?
