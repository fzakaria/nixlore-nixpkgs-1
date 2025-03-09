From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] pytestCheckHook: support inclusion and exclusion of path globs, test items, keywords, and markers
Date: Sun, 09 Mar 2025 14:24:33 +0000
Message-ID: <386513.c2708882856@nixpkgs.nixlore.dev>
In-Reply-To: <386513@nixpkgs.nixlore.dev>
References: <386513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386513#issuecomment-2708882856
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Do you think we should rename from `disabledTests` to `excludeTests` and `disabledTestPaths` to `excludeTestPaths`?

This way, we can call the whole set of arguments:
- `includeTestPaths`, `excludeTestPaths`
- `includeTests`, `excludeTests`
- `includeTestMarks`, `excludeTestMarks`

Ping @wolfgangwalther
