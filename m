From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] workflows/labels: add bottleneck for throttling
Date: Tue, 17 Jun 2025 12:20:03 +0000
Message-ID: <417512.c2980159026@nixpkgs.nixlore.dev>
In-Reply-To: <417512@nixpkgs.nixlore.dev>
References: <417512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417512#issuecomment-2980159026
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Off topic:

> The last run was ~25 PRs

This was estimated from log line numbers. Would it be easy to add a PR count to [`GITHUB_STEP_SUMMARY`](https://docs.github.com/en/actions/writing-workflows/choosing-what-your-workflow-does/workflow-commands-for-github-actions#adding-a-job-summary)? Or alternatively print a workflow annotation with the total count?
