From: "jbedo" <jbedo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rPackages.curl: 5.2.1 -> 6.0.1
Date: Thu, 16 Jan 2025 02:58:55 +0000
Message-ID: <367838.c2594370048@nixpkgs.nixlore.dev>
In-Reply-To: <367838@nixpkgs.nixlore.dev>
References: <367838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367838#issuecomment-2594370048
X-GitHub-Login: jbedo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Hey, will this fix come to 24.11? Now rPackages.curl 5.2.1 is still on 24.11. I'm hesitant about migrating to unstable for it.

We could potentially backport it, but since it's a major version bump I'm unsure if it includes breaking changes. Looking at the codebase it might be ok, but needs some testing.
