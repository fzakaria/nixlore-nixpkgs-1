From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [WIP] libcapsule: init at 0.20240806.0; libglcapsule: init; libGL: point to libglcapsule and make supporting changes
Date: Sat, 22 Mar 2025 22:04:15 +0000
Message-ID: <337995.c2745889211@nixpkgs.nixlore.dev>
In-Reply-To: <337995@nixpkgs.nixlore.dev>
References: <337995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337995#issuecomment-2745889211
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'll probably just remove the libgl changes from this PR altogether. The PR did a scope creep (which is why it targets master). I don't remember whether libcapsule and the builder I made work.

Definitely before replacing libgl, a lot of testing will be required. I'm thankfully on spring break the next week so I can finally get around to some of these PRs.
