From: "hacklschorsch" <hacklschorsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [24.05] gitlab-runner: 16.11.1 -> 17.1.0
Date: Tue, 02 Jul 2024 13:37:20 +0000
Message-ID: <321783.c2203190351@nixpkgs.nixlore.dev>
In-Reply-To: <321783@nixpkgs.nixlore.dev>
References: <321783@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321783#issuecomment-2203190351
X-GitHub-Login: hacklschorsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I created PR #324042 for the preCloneScript fix.

(IDK if downgrading GitLab to 16.x again in the stable channel is an option - this might break things badly for everyone who has successfully upgraded, no?)
