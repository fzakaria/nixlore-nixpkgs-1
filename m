From: "3541" <3541@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Fix venv creation in Python environments
Date: Wed, 28 Feb 2024 10:41:31 +0000
Message-ID: <275701.c1968704803@nixpkgs.nixlore.dev>
In-Reply-To: <275701@nixpkgs.nixlore.dev>
References: <275701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275701#issuecomment-1968704803
X-GitHub-Login: 3541
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@domenkozar I am not aware of any specific shortcomings—although very possible there are edge cases of which I am not aware. On testing, I think at least the cases covered by my manual verification detailed above would be good.

If @cwp is happy with the approach and willing to pull my patch into this PR, that would let us keep the thread all in one place. Otherwise, I can raise an alternative change in order to run CI.
