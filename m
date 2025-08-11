From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] maintainers/hydra-report.hs: migrate to nix-eval-jobs
Date: Mon, 11 Aug 2025 15:12:09 +0000
Message-ID: <425216.c3175305393@nixpkgs.nixlore.dev>
In-Reply-To: <425216@nixpkgs.nixlore.dev>
References: <425216@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425216#issuecomment-3175305393
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> No that's hydra-eval-job_set_ which parses the output of `nix-eval-jobs`.

I'm even more confused now :D

- This PR replaces `hydra-eval-jobs` with `nix-eval-jobs`.
- The link you posted calls `hydra_eval_jobs` - no idea what that is, can't find it in the repo. (I misread that as `hydra-eval-jobs`)
- There is also `hydra-eval-jobset`: https://github.com/NixOS/hydra/blob/master/src/script/hydra-eval-jobset

So, I should confirm with `hydra-eval-jobset`? Ok, I will try.
