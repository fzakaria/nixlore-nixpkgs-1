From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] `buildPythonPackage` , `buildPythonApplication`: take `installCheck`-related attributes directly
Date: Mon, 08 Jul 2024 00:49:33 +0000
Message-ID: <324124.c2212690808@nixpkgs.nixlore.dev>
In-Reply-To: <324124@nixpkgs.nixlore.dev>
References: <324124@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324124#issuecomment-2212690808
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That's indeed another way to go.

The decision to implement `doCheck` with  `doInstallCheck` dates back to 2016, in commit 3e05cce97ca3ea9eee42a17c8bc0b89345b5d0b6 made by @FRidh in #18143. The comment mentioning the long-term goal to move to `installCheckPhase` was added in 2019 in commit f7e28bf5d8181926e600a222cb70180519d09726.
