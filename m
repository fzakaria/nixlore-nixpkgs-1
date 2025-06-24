From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] workflows/labels: manage stale & merge conflict labels
Date: Tue, 24 Jun 2025 17:05:48 +0000
Message-ID: <419481.rc2164509387@nixpkgs.nixlore.dev>
In-Reply-To: <419481.rc2164414251@nixpkgs.nixlore.dev>
References: <419481@nixpkgs.nixlore.dev> <419481.rc2164414251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419481#discussion_r2164509387
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/workflows/labels.yml b/.github/workflows/labels.yml
> @@ -128,102 +123,68 @@ jobs:
> [...]
> -                      status: 'success',
> -                      exclude_pull_requests: true,
> -                      head_sha: pull_request.head.sha
> -                    })).data.workflow_runs[0]?.id
> -
> -                  // Newer PRs might not have run Eval to completion, yet. We can skip them, because this
> -                  // job will be run as part of that Eval run anyway.
> -                  if (log('Last eval run', run_id ?? '<pending>', !run_id))

Since this part is heavily changed in this PR, I will provide a fix when I re-apply this PR.
