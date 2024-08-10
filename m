From: "gador" <gador@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add aiosonic and onecache dependency
Date: Sat, 10 Aug 2024 08:26:01 +0000
Message-ID: <332808.r2231376873@nixpkgs.nixlore.dev>
In-Reply-To: <332808@nixpkgs.nixlore.dev>
References: <332808@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332808#pullrequestreview-2231376873
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Thank you for your PR!
Don't be intimidated by the number of change requests ;-) . Overall it boils down to:
- Using `pytestCheckHook`
- Disabling the tests which require network
- Adding the test dependencies
- Removing coverage and black from pytest
- Small nitpicks

Everything else looks good to me. Please be sure to squash the commits to the corresponding package after you apply those changes.  
If you have questions, just ask :+1:
