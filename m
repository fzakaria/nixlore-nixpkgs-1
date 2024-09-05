From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos: support dm-verity
Date: Thu, 05 Sep 2024 17:01:35 +0000
Message-ID: <336983.c2332228849@nixpkgs.nixlore.dev>
In-Reply-To: <336983@nixpkgs.nixlore.dev>
References: <336983@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336983#issuecomment-2332228849
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Next time, I'll use "intent to merge in a day" @nikstur, rather than merging immediately.

I do think that the test as currently written has value to me, even if it's not minimal. It's a worked example of how I could configure my own system to use `dm-verity`.

Beyond the value of a minimal test, I think that holding a PR up because of test minimality is the wrong approach. Tests have no backwards compatibility concerns and can be iterated on easily in future PRs. I see that @msanft has already [started on that](https://github.com/NixOS/nixpkgs/pull/339745). The feedback cycle is much more effective with real-world experience in addition to a canned test. As a result, I'd rather get code velocity and some forward movement, _especially_ if the module's options are sane and minimal themselves.
