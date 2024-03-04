From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] onnxruntime: fix evaluation with cudaSupport
Date: Mon, 04 Mar 2024 11:38:04 +0000
Message-ID: <291874.c1976385568@nixpkgs.nixlore.dev>
In-Reply-To: <291874@nixpkgs.nixlore.dev>
References: <291874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291874#issuecomment-1976385568
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changing the base should be fairly easy.

1. Mark this PR as a draft
2. Change the merge base (See https://docs.github.com/en/pull-requests/collaborating-with-pull-requests/proposing-changes-to-your-work-with-pull-requests/changing-the-base-branch-of-a-pull-request)
3. If the "Reviewers" panel isn't filled with a lot of people and your PR still has just one commit, mark it as ready again

You *could* rebase this commit too, but I don't think that will be needed when switching from nixos-unstable to master
