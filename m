From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvmPackages_20: 20.1.6 -> 20.1.8
Date: Mon, 28 Jul 2025 12:07:01 +0000
Message-ID: <414615.r3062270144@nixpkgs.nixlore.dev>
In-Reply-To: <414615@nixpkgs.nixlore.dev>
References: <414615@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414615#pullrequestreview-3062270144
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I got confused about this PR.  From what I can tell, this was originally an update from 20.1.5 to 20.1.6, then that update got cherry-picked onto staging-next and pushed directly without a note on this PR by @k900, and then this PR was quietly turned into a 20.1.6 to 20.1.8 update PR, making my previous comments obsolete.  I think??

Anyway, looks fine in its current state.  If I'm right about what happened, would have been significantly less confusing to do so by merging the PR into staging-next, and then opening a new one for the next update…

Reviewed-by: alyssais <alyssais@users.noreply.github.com>
