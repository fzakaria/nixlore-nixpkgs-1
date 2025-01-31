From: "LucasFA" <LucasFA@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] whatsapp-for-linux: rename to wasistlos
Date: Fri, 31 Jan 2025 16:46:21 +0000
Message-ID: <377990.c2627787456@nixpkgs.nixlore.dev>
In-Reply-To: <377990@nixpkgs.nixlore.dev>
References: <377990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377990#issuecomment-2627787456
X-GitHub-Login: LucasFA
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

TLDR: Closing and opening the PR again should re-run the codeowners and eval jobs.

The eval workflow sseems to activate on `pull_request_target`, which according to the [documentation from GitHub](https://docs.github.com/en/actions/writing-workflows/choosing-when-your-workflow-runs/events-that-trigger-workflows#pull_request_target) activates on (among other things), reopening. The codeowners is specifically stated to run on PR reopening.
