From: "viperML" <viperML@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitlab-ci-local: add rsync to wrapper
Date: Wed, 16 Apr 2025 07:58:53 +0000
Message-ID: <399084.c2808729373@nixpkgs.nixlore.dev>
In-Reply-To: <399084@nixpkgs.nixlore.dev>
References: <399084@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399084#issuecomment-2808729373
X-GitHub-Login: viperML
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> * Formatting issue
> * Is `rsync` called at a specific place in the code? If so, we could maybe patch directly.

It is used in different places here, but I don't feel confident having a patching solution that is easy to maintain as the codebase changes: https://github.com/firecow/gitlab-ci-local/blob/819563b817614edb6afe60890ae78d47424614f3/src/job.ts
