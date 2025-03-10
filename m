From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] scx.full: 1.0.9 -> 1.0.10
Date: Mon, 10 Mar 2025 05:52:55 +0000
Message-ID: <388603.c2709506482@nixpkgs.nixlore.dev>
In-Reply-To: <388603@nixpkgs.nixlore.dev>
References: <388603@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388603#issuecomment-2709506482
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Culprit is https://github.com/sched-ext/scx/pull/1456, that fixed a bug but raised another, and unfortunately got in a release :(

EDIT: upstream issue: https://github.com/sched-ext/scx/issues/1482
