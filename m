From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nsncd: unstable-2024-03-18 -> unstable-2024-08-06
Date: Tue, 06 Aug 2024 10:51:12 +0000
Message-ID: <332688.c2270985682@nixpkgs.nixlore.dev>
In-Reply-To: <332688@nixpkgs.nixlore.dev>
References: <332688@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332688#issuecomment-2270985682
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If upstream is slow, I would rather revert that commit and hold off with the Rust upgrade than depend on fetching a commit that's liable to disappear in future when GitHub GCs.
