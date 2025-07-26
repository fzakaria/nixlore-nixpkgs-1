From: "whitequark" <whitequark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] yosys*: cleanup, update
Date: Sat, 26 Jul 2025 11:38:21 +0000
Message-ID: <397611.c3121664437@nixpkgs.nixlore.dev>
In-Reply-To: <397611@nixpkgs.nixlore.dev>
References: <397611@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397611#issuecomment-3121664437
X-GitHub-Login: whitequark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Ok! I just realized that 0.55.0 was released. Is it also having the same issue?

Release 0.55 has the same issue as release 0.54; the PR with the bugfix was merged the day after the 0.55 release.

> If so, then I'll update `yosys` to `0.55.0-unstable-2025-07-25`.

This is referring to essentially current HEAD, right? If so, that sounds right to me.
