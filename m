From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/81] haskellPackages: update stackage and hackage
Date: Mon, 11 Nov 2024 22:00:27 +0000
Message-ID: <354270.c2469142826@nixpkgs.nixlore.dev>
In-Reply-To: <354270@nixpkgs.nixlore.dev>
References: <354270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354270#issuecomment-2469142826
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We'll have to wait for the next `staging-next` iteration to restart this iteration (i.e. for the current staging becoming staging-next). This is because I accidentally merged in `staging` instead of `staging-next`. Unfortunately, I don't think there is a way to revert this merge without making it impossible to properly merge in `staging-next` or `master` until that merge is reverted (see <https://git.github.io/htmldocs/howto/revert-a-faulty-merge.html>).

The queue is full anyway currently and our jobset is temporarily deactivated.
