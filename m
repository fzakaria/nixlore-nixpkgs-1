From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libcCross: set to `null` rather than using `assert` in nonsense scenarios
Date: Tue, 10 Sep 2024 16:07:20 +0000
Message-ID: <340331.c2341373061@nixpkgs.nixlore.dev>
In-Reply-To: <340331@nixpkgs.nixlore.dev>
References: <340331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340331#issuecomment-2341373061
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am not sure this is actually better. Yes, it is bad that things relied upon the `assert`, but at the same time we really *don't* want `libcCross` used in the native case.

The thing ought not to exist at all, and insofar that the `assert` discourages its use, that's good.

Could we at least put back a warning (that will fail ofborg) or something?
