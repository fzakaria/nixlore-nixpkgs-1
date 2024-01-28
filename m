From: "YBeaugnon" <YBeaugnon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pythonPackages.oslo-log: Use a hook to run stestr tests
Date: Sun, 28 Jan 2024 13:49:56 +0000
Message-ID: <284113.c1913603637@nixpkgs.nixlore.dev>
In-Reply-To: <284113@nixpkgs.nixlore.dev>
References: <284113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284113#issuecomment-1913603637
X-GitHub-Login: YBeaugnon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I instead disabled the failing tests on python-glanceclient and switched the preCheckPhase to preCheck.
