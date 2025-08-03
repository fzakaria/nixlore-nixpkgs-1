From: "christoph-heiss" <christoph-heiss@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] floorp: disable LTO
Date: Sun, 03 Aug 2025 14:13:56 +0000
Message-ID: <422814.r3082194815@nixpkgs.nixlore.dev>
In-Reply-To: <422814@nixpkgs.nixlore.dev>
References: <422814@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422814#pullrequestreview-3082194815
X-GitHub-Login: christoph-heiss
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Approving this seeing as 
- 11.29.0 didn't fix the problem
- disabling LTO seems to actually fix it
- upstream does not use LTO themselves
- the performance impact isn't _that_ bad, as above
- and it doesn't break anything else

Smoke-tested the change too.

Reviewed-by: christoph-heiss <christoph-heiss@users.noreply.github.com>
