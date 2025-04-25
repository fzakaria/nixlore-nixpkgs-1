From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] apksigner: 34.0.5-unstable-2024-03-06 -> 35.0.6-unstable-2024-11-15
Date: Fri, 25 Apr 2025 10:33:35 +0000
Message-ID: <401142.r2793697061@nixpkgs.nixlore.dev>
In-Reply-To: <401142@nixpkgs.nixlore.dev>
References: <401142@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401142#pullrequestreview-2793697061
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also ideally changes should be atomic. A large change in one commit makes backporting harder.

Ideally we would want to have a version update commit (which includes all the changes that we need it to build and function properly). And another commit touching meta.
