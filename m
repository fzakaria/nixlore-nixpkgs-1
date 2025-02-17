From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cc-wrapper: warn about cross-compile only with non-default
Date: Mon, 17 Feb 2025 21:20:13 +0000
Message-ID: <379593.r2621967380@nixpkgs.nixlore.dev>
In-Reply-To: <379593@nixpkgs.nixlore.dev>
References: <379593@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379593#pullrequestreview-2621967380
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks; a lot of build systems seem to do this so I think this is a good change in principle. This will need the base branch changing to `staging`, as it will cause a mass rebuild of packages.
