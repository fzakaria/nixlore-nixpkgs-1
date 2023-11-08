From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/fwupd: make auto-refresh run (and work)
Date: Wed, 08 Nov 2023 15:24:39 +0000
Message-ID: <261993.c1802114944@nixpkgs.nixlore.dev>
In-Reply-To: <261993@nixpkgs.nixlore.dev>
References: <261993@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261993#issuecomment-1802114944
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The .service file from upstream contains `SuccessExitStatus=2', so that’s not the reason for the error and we don’t need the `--force' flag.

Could it be a transient network problem on your side?

I’ve been running with this change in place for quite a while before opening the PR and I haven’t had any problems.
