From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.watchdog: 4.0.2 -> 6.0.0
Date: Mon, 04 Nov 2024 09:21:55 +0000
Message-ID: <353510.r2412549994@nixpkgs.nixlore.dev>
In-Reply-To: <353510@nixpkgs.nixlore.dev>
References: <353510@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353510#pullrequestreview-2412549994
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Please migrate `pytestFlagsArray` to `disabledTests` and check if the listed tests still are failing.

As `nativeCheckInputs` contain `pytest-cov-stub` it looks like that `postPatch` can be removed.
