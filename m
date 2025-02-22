From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/vault-agent: fix ExecStart generation when a vault package is set
Date: Sat, 22 Feb 2025 18:33:10 +0000
Message-ID: <384031.r2635143379@nixpkgs.nixlore.dev>
In-Reply-To: <384031@nixpkgs.nixlore.dev>
References: <384031@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384031#pullrequestreview-2635143379
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

This makes a lot of sense to me! Not sure why we did not do that in the first place, given we use `flavour` literally everywhere else in that module.

Thanks :)

Tested this by modifying and running the `vault-agent` (and `consul-template`) VM tests locally.

And thanks for writing the motivation behind this change into the commit message as well and not just the PR comment :)

Reviewed-by: emilylange <emilylange@users.noreply.github.com>
