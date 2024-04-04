From: "paveloom" <paveloom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mold: tbb: 2021.8.0 -> 2021.11.0
Date: Thu, 04 Apr 2024 15:13:40 +0000
Message-ID: <301549.r1980231014@nixpkgs.nixlore.dev>
In-Reply-To: <301549@nixpkgs.nixlore.dev>
References: <301549@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301549#pullrequestreview-1980231014
X-GitHub-Login: paveloom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems like this PR already contains the commit from https://github.com/NixOS/nixpkgs/pull/301391. I would suggest removing that commit from this PR (since it doubles the effort for reviewers) and marking this PR as a draft.

That said, I tested the change, and it's all right.
