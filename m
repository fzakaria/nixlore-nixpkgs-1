From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.islpy: 2024.1 -> 2024.2
Date: Thu, 05 Sep 2024 06:29:30 +0000
Message-ID: <339720.c2330705196@nixpkgs.nixlore.dev>
In-Reply-To: <339720@nixpkgs.nixlore.dev>
References: <339720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339720#issuecomment-2330705196
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I am away from home this week so I cannot manually test this, but diffs seem good to me.

No worry, I will double-check before merging.



> Is there a reason for removing the disabled attribute? Was it because it's an unsupported python version, so it was a noop?

Actually, this attribute is not that useful when the mentioned version is older than the pair we currently support in nixpkgs (3.11 and 3.12 currently).
It is a bit annoying to keep synced with upstream, so I tend to remove them now.
