From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vim: 9.1.1385 -> 9.1.1401
Date: Thu, 22 May 2025 17:51:13 +0000
Message-ID: <409697.c2902081489@nixpkgs.nixlore.dev>
In-Reply-To: <409697@nixpkgs.nixlore.dev>
References: <409697@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409697#issuecomment-2902081489
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Please do a rebase instead of a merge commit, so we have just one commit in the PR.

> Half of it is vim plugins BTW, so probably isn't so bad for hydra

I've been told that the sheer number turns into a queue churn for Hydra no matter how tiny, so until Hydra gets beefier, 1000+ is a definitional problem. But I don't administer the thing.
