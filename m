From: "DeeUnderscore" <DeeUnderscore@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] streamlink: 6.7.3 -> 6.7.4
Date: Wed, 15 May 2024 01:49:16 +0000
Message-ID: <311177.c2111434352@nixpkgs.nixlore.dev>
In-Reply-To: <311177@nixpkgs.nixlore.dev>
References: <311177@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311177#issuecomment-2111434352
X-GitHub-Login: DeeUnderscore
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Dropping the `exceptiongroup` input trips `pythonRuntimeDepsCheckHook`, since it doesn't understand environment constraints in the wheel's `Requires-Dist`. I've been meaning to look at a clean way of solving this.
