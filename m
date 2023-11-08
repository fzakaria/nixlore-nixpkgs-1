From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] `lib.fileset.gitTracked`: init
Date: Wed, 08 Nov 2023 20:52:37 +0000
Message-ID: <264891.c1802657538@nixpkgs.nixlore.dev>
In-Reply-To: <264891@nixpkgs.nixlore.dev>
References: <264891@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264891#issuecomment-1802657538
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@fricklerhandwerk No it _cannot_ be done with existing functions (unless you pretty much copy what I did in this PR). `lib.git.lsTrackedFiles` doesn't exist, and even if it did, it would be a bunch less efficient than the function in this PR.

I really think something like this PR is required for an enjoyable experience with the file set library. Nobody (me included) wants to have to manually filter out files not tracked by Git.
