From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] zeno-backends-*/plugins-*: init at 1.1.0
Date: Fri, 13 Dec 2024 12:38:20 +0000
Message-ID: <364855.c2541359274@nixpkgs.nixlore.dev>
In-Reply-To: <364855@nixpkgs.nixlore.dev>
References: <364855@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364855#issuecomment-2541359274
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> We are currently working on removing usages of `darwin.apple_sdk.frameworksn see #354146.

I generated the packages with `nix-init`, which has put the darwin framework there. I removed it and restricted the platform to Linux for now (the zenoh main package is also restricted to Linux).
