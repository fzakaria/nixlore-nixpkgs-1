From: "hacklschorsch" <hacklschorsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [24.05] gitlab-runner: 16.11.1 -> 17.1.0
Date: Tue, 02 Jul 2024 13:13:01 +0000
Message-ID: <321783.c2203125315@nixpkgs.nixlore.dev>
In-Reply-To: <321783@nixpkgs.nixlore.dev>
References: <321783@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321783#issuecomment-2203125315
X-GitHub-Login: hacklschorsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This broke our CI server:  We use `preCloneScript` but that has been [deprecated in March 2023](https://about.gitlab.com/blog/2023/03/27/changes-to-the-preclonescript/).

Do you guys even read the release notes before merging major version upgrades into the 'stable' channel?
