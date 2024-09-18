From: "bryango" <bryango@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] git-branchless: 0.9.0 -> 0.10.0 & fix build
Date: Wed, 18 Sep 2024 20:56:39 +0000
Message-ID: <342278.c2359390383@nixpkgs.nixlore.dev>
In-Reply-To: <342278@nixpkgs.nixlore.dev>
References: <342278@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342278#issuecomment-2359390383
X-GitHub-Login: bryango
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems that most of the test skips in #339023 are actually necessary as they are also failing on the upstream master; see e.g. a log cache of the current upstream CI test failures: [git-branchless-job-logs.txt](https://github.com/user-attachments/files/17016948/git-branchless-job-logs.txt). Fortunately, most of them seem to be harmless.

I have added some comments in `checkFlags` to explain the nature of these failures.
