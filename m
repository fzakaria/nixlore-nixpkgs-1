From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib: Discourage use of extend
Date: Sun, 13 Apr 2025 10:30:30 +0000
Message-ID: <376033.c2799897030@nixpkgs.nixlore.dev>
In-Reply-To: <376033@nixpkgs.nixlore.dev>
References: <376033@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376033#issuecomment-2799897030
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think in general the situation currently is quite broken and inconsistent. e.g. a lot of people do not use `legacyPackages` but `import nixpkgs {}` to be able to use overlays and they then do not get the extended version of lib anyway.

So I think a breaking change that introduces a `lib.lib` is worth it. My two cents.

The injecting into the global `lib` namespace is just ripe with confusion
