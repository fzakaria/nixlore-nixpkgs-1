From: "nicoonoclaste" <nicoonoclaste@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] mpvScripts: Add generic tests to all drvs
Date: Tue, 19 Dec 2023 00:55:36 +0000
Message-ID: <272088.c1861928568@nixpkgs.nixlore.dev>
In-Reply-To: <272088@nixpkgs.nixlore.dev>
References: <272088@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272088#issuecomment-1861928568
X-GitHub-Login: nicoonoclaste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> In the case of `thumbnail`, could `scriptName` also support being a list of strings?

I didn't want to go change `wrapMpv`'s API within this PR, but yes this could be a decent solution.
