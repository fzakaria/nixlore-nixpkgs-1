From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] dotnet: default to source-built sdk/runtimes
Date: Wed, 08 Jan 2025 19:39:12 +0000
Message-ID: <363008.c2578486098@nixpkgs.nixlore.dev>
In-Reply-To: <363008@nixpkgs.nixlore.dev>
References: <363008@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363008#issuecomment-2578486098
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm converting this back to draft because the x86_64-darwin SDK builds are still timing out, and I don't want to break more things on that platform.  I've been able to build them locally in the past, but they're either deadlocking intermittently, or in some system-dependent way.  I haven't been able to test any of this on a native x86_64-darwin machine.
