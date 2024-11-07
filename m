From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] swift: Workaround Hydra darwin build problem
Date: Thu, 07 Nov 2024 18:40:15 +0000
Message-ID: <354192.c2462966138@nixpkgs.nixlore.dev>
In-Reply-To: <354192@nixpkgs.nixlore.dev>
References: <354192@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354192#issuecomment-2462966138
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think it would be worth trying the commit immediately before and after the merge of https://github.com/ninja-build/ninja/pull/2177, since the changelog disclaims it as potentially breaking builds.
