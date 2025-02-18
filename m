From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.blosc2: make torch tests optional, enabled by default
Date: Tue, 18 Feb 2025 22:15:52 +0000
Message-ID: <383173.c2667044497@nixpkgs.nixlore.dev>
In-Reply-To: <383173@nixpkgs.nixlore.dev>
References: <383173@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383173#issuecomment-2667044497
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Another alternative is `lib.meta.availableOn` that would allow you to omit the torch dependency automatically on platforms where it's not available. I'm sure that by making torch a build-time dependency by default we're effectively disabling `blosc2` for _some_ platforms where torch isn't available.

my motivation is to be able to disable it on platforms where torch is availible eg darwin/linux
