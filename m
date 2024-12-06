From: "pitkling" <pitkling@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sourcegit: init at 2025.1
Date: Fri, 06 Dec 2024 10:01:12 +0000
Message-ID: <303865.c2522712059@nixpkgs.nixlore.dev>
In-Reply-To: <303865@nixpkgs.nixlore.dev>
References: <303865@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303865#issuecomment-2522712059
X-GitHub-Login: pitkling
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the PR! Just a note here: I tested this on Darwin. SourceGit builds fine and starts without problems. However, it does not show the differences introduced by current changes or when selecting two different commits (it just says `NO CHANGES OR ONLY EOL CHANGES`).

It seems that is an upstream problem of version 8.30.1, since I got the same behavior with the upstream release from their GitHub page. The current upstream release (8.41) shows the diffs correctly. So it might be worth bumping the version used in this PR (in the hope that it's just a simple version bump).
