From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.pprintpp: drop nose dependency
Date: Mon, 29 Jul 2024 12:50:49 +0000
Message-ID: <330705.c2255848450@nixpkgs.nixlore.dev>
In-Reply-To: <330705@nixpkgs.nixlore.dev>
References: <330705@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330705#issuecomment-2255848450
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That looks like you’re building the wrong version of the package. It’s still using nose and https://github.com/joaonc/pprintpp2/commit/9c65ae8e89ddb71d58153b1531dc969a5948d244 should have removed the use of the `parameterized` library.
