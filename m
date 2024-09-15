From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Potentially deprecate or change source for Duckstation due to License Change
Date: Sun, 15 Sep 2024 03:33:36 +0000
Message-ID: <341915.c2351337361@nixpkgs.nixlore.dev>
In-Reply-To: <341915@nixpkgs.nixlore.dev>
References: <341915@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/341915#issuecomment-2351337361
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Disclaimer: IANAL.

There has been no such license change. You cannot change the license of other people's code without their explicit consent or revoke the GPL on your own. The only thing the author can do is dual-license their own parts of the code but they must still obey the GPL for any new code until they actually relicense their project by either getting all other past contributors to consent to relicensing or removing their code.

The code therefore remains GPL and the primary author is in violation of it due to their "relicensing" attempt 2 weeks ago. Any code newer than https://github.com/stenzek/duckstation/commit/25bc8a64803df7e702db66e0f11d7b7d0fdc99f2 is in violation of the GPL. Since they're in violation, we'd be in violation too if we shipped their code. There is no legal way to ship the "relicensed" Duckstation I'm afraid.

Our current options are to either remove the package which isn't too far fetched as upstream is clearly an malicious actor or to ship the last version not in violation of the GPLv3. I'd favour the latter as there will surely be a new upstream or a massive backpedal of the current upstream in the coming weeks.
