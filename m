From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openjpeg: don't use vendored libs in tests
Date: Wed, 13 Nov 2024 15:49:40 +0000
Message-ID: <355345.r2433638971@nixpkgs.nixlore.dev>
In-Reply-To: <355345@nixpkgs.nixlore.dev>
References: <355345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355345#pullrequestreview-2433638971
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems reasonable. Scary to disable that many tests, but it’s not like our current package was passing them anyway. (But maybe we should just disable the `jpylyzer` ones unconditionally if they all fail, if that’s a thing we can do.)
