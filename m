From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] python packages updates
Date: Sun, 31 Mar 2024 05:13:17 +0000
Message-ID: <298486.r1970101184@nixpkgs.nixlore.dev>
In-Reply-To: <298486@nixpkgs.nixlore.dev>
References: <298486@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298486#pullrequestreview-1970101184
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Lots of packages are missing `nativeCheckInputs` (or `doCheck = false` in case there are no tests).
