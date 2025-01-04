From: "niklaskorz" <niklaskorz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] iterm2: 3.5.10 -> 3.5.11
Date: Sat, 04 Jan 2025 11:45:45 +0000
Message-ID: <370402.c2571264079@nixpkgs.nixlore.dev>
In-Reply-To: <370402@nixpkgs.nixlore.dev>
References: <370402@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370402#issuecomment-2571264079
X-GitHub-Login: niklaskorz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@DimitarNestorov 3.5.10 thankfully wasn't backported to 24.11. Ideally you'd create a manual backport PR cherry-picking the update commits from both PRs (so the vulnerable version isn't backported in isolation).
