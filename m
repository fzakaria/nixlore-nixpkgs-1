From: "Peefy" <Peefy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kcl-cli: init at 0.8.5
Date: Mon, 08 Apr 2024 12:19:49 +0000
Message-ID: <302488.c2042602432@nixpkgs.nixlore.dev>
In-Reply-To: <302488@nixpkgs.nixlore.dev>
References: <302488@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/302488#issuecomment-2042602432
X-GitHub-Login: Peefy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I don't think one can manually trigger this check.
> 
> You might want to `git fetch origin master:master`, `git rebase origin/master` and then `git push --force-with-lease` to trigger a re-run of all CI.

Thank you! I trigger the CI and it is still failed.
