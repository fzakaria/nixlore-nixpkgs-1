From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] autoAddDriverRunpathHook: init
Date: Sun, 31 Mar 2024 15:01:07 +0000
Message-ID: <297212.c2028788335@nixpkgs.nixlore.dev>
In-Reply-To: <297212@nixpkgs.nixlore.dev>
References: <297212@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/297212#issuecomment-2028788335
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I still believe this should have been a git mv of the existing hook to by-name followed by one inherit line in cuda-packages.nix, but you're right it's better we move on

That would work if everything was gated behind `config.cudaSupport`, but there was likely free usages of the hook somewhere.

Any warning emitted during ofborg eval will be a failure.
