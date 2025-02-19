From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] stig: fix evaluation dropping check dependency `python3Packages.asynctest`
Date: Wed, 19 Feb 2025 21:01:06 +0000
Message-ID: <383465.r2627970032@nixpkgs.nixlore.dev>
In-Reply-To: <383465@nixpkgs.nixlore.dev>
References: <383465@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383465#pullrequestreview-2627970032
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Please use `pyproject = true` and add `build-system`.
