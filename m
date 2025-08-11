From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] maintainers/hydra-report.hs: migrate to nix-eval-jobs
Date: Mon, 11 Aug 2025 15:49:53 +0000
Message-ID: <425216.c3175481111@nixpkgs.nixlore.dev>
In-Reply-To: <425216@nixpkgs.nixlore.dev>
References: <425216@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425216#issuecomment-3175481111
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> So, I should confirm with `hydra-eval-jobset`? Ok, I will try.

Would be the next simplest thing to try short of setting up a Hydra. Alternatively we could try injecting some booleans into Hydra's test suite and see if it fails. I've also tried asking people who actually know more about Hydra, but haven't heard back yet.
