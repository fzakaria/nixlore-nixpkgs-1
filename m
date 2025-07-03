From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux: Enable Virtualbox guest modules
Date: Thu, 03 Jul 2025 18:25:07 +0000
Message-ID: <421925.c3033170893@nixpkgs.nixlore.dev>
In-Reply-To: <421925@nixpkgs.nixlore.dev>
References: <421925@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421925#issuecomment-3033170893
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I meant what do they do about the out-of-tree modules? Just not provide them?

I’m not certain but I assume that you can install the packages and they override the upstream kernel ones in the filesystem. We could allow that (but our module aggregator’s `buildEnv` call currently doesn’t).
