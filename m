From: "ryand56" <ryand56@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] [25.05] cinny-{unwrapped,desktop}: 4.6.0 -> 4.8.0
Date: Sun, 01 Jun 2025 10:18:22 +0000
Message-ID: <410663.c2926976441@nixpkgs.nixlore.dev>
In-Reply-To: <410663@nixpkgs.nixlore.dev>
References: <410663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410663#issuecomment-2926976441
X-GitHub-Login: ryand56
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The check-cherry-picks failure is very confusing. It somehow looks like the job ran in the context of your fork and can't find the last two commits on master. Could you please rebase to trigger it again?

Yeah, I created this PR before the last two commits were merged into master. I'll rebase
