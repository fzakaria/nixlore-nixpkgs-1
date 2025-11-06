From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] gpac: add ffmpeg support & refactor
Date: Thu, 06 Nov 2025 21:51:35 +0000
Message-ID: <424904.c3499526035@nixpkgs.nixlore.dev>
In-Reply-To: <424904@nixpkgs.nixlore.dev>
References: <424904@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424904#issuecomment-3499526035
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

One thing I should note, actually: I don't think that this should be updated on a daily basis. Nixpkgs just isn't built to handle that. The unstable build should be advanced on more of a "the update bot triggered, and the changes made are substantial" basis, for the most part (absent e.g. a bug that is fixed in upstream, in which case a manual update would make sense).
