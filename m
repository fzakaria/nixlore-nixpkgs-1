From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pytest-xdist: change pytestFlagsArray in preCheck hook
Date: Sat, 09 Nov 2024 23:48:02 +0000
Message-ID: <354791.c2466513311@nixpkgs.nixlore.dev>
In-Reply-To: <354791@nixpkgs.nixlore.dev>
References: <354791@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354791#issuecomment-2466513311
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A significant package that indirectly depends on pytest-xdist
@ofborg build python311Packages.numpy python311Packages.numpy.tests python312Packages.numpy python312Packages.numpy.tests

A large package touching a lot of Python packages
@ofborg build python311Packages.tensorflow
