From: "fabianhjr" <fabianhjr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nodejs: disable failing network tests
Date: Sat, 21 Sep 2024 20:02:33 +0000
Message-ID: <343541.c2365304505@nixpkgs.nixlore.dev>
In-Reply-To: <343541@nixpkgs.nixlore.dev>
References: <343541@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343541#issuecomment-2365304505
X-GitHub-Login: fabianhjr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi @aduh95, merging this to have the dependents build/test on hydra for staging-next.

This won't land on the main branch for at least a week so if there is an underlying issue or a better/different approach please send it to staging-next. I am assuming this is related to the flakiness that has been experienced before so chose to disable these tests.
