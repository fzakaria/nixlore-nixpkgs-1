From: "bbenne10" <bbenne10@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Python3Packages.simplekv: Improperly adds pytestCheckHook to dependencies
Date: Mon, 10 Mar 2025 20:34:31 +0000
Message-ID: <382050.c2711761345@nixpkgs.nixlore.dev>
In-Reply-To: <382050@nixpkgs.nixlore.dev>
References: <382050@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/382050#issuecomment-2711761345
X-GitHub-Login: bbenne10
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was incorrect: We can declare grouped dependencies by setting `optional-dependencies` to an attrSet (a pattern I had not encountered before, but very useful). [I have a opened a PR for this](https://github.com/NixOS/nixpkgs/pull/388796) which also adds me as a co-maintainer of this package.
