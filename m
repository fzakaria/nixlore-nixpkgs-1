From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] siyuan: add desktop entry & icon, enable wayland ime
Date: Sun, 25 Aug 2024 01:48:51 +0000
Message-ID: <337021.c2308615075@nixpkgs.nixlore.dev>
In-Reply-To: <337021@nixpkgs.nixlore.dev>
References: <337021@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337021#issuecomment-2308615075
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Thanks for the corrections. I've made the changes and I'm wondering if I should make another commit to this branch, or am I supposed to amend the previous one and force push instead?


Having multiple commits in a nixpkgs PR is usually only needed when separating out different parts of the PR changes (e.g. one commit per package added).
Here, it's just some small changes to one file, so one commit should be optimal.
