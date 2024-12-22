From: "lucasew" <lucasew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rabbitmq-server: Fix reported version
Date: Sun, 22 Dec 2024 17:19:40 +0000
Message-ID: <367395.c2558526041@nixpkgs.nixlore.dev>
In-Reply-To: <367395@nixpkgs.nixlore.dev>
References: <367395@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367395#issuecomment-2558526041
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Would it be possible to add a version test in `passthru.tests` or via `versionCheckHook`?

I'd advocate for the hook because it runs in checkPhase instead of passthru.tests and nixpkgs-review today doesn't look into passthru.tests. That check would always run in a bump.
