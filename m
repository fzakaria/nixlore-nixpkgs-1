From: "bittner" <bittner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: duplicity: build fails for Black version conflict (required version `24` does not match `25.1.0`)
Date: Wed, 26 Mar 2025 09:32:33 +0000
Message-ID: <392506.c2753741776@nixpkgs.nixlore.dev>
In-Reply-To: <392506@nixpkgs.nixlore.dev>
References: <392506@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/392506#issuecomment-2753741776
X-GitHub-Login: bittner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks @tanya1866 and @corngood for fixing the issue!

I still wonder whether it's a good idea to run the Python tests with `nixos-rebuild`. The duplicity test suite takes rather long to run and thus increases the build time significantly. Shouldn't checks and tests better run in the CI infrastructure?
