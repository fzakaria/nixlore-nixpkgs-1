From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] prusa-slicer: fix build on darwin
Date: Sat, 27 Jan 2024 01:13:40 +0000
Message-ID: <283675.c1912892098@nixpkgs.nixlore.dev>
In-Reply-To: <283675@nixpkgs.nixlore.dev>
References: <283675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/283675#issuecomment-1912892098
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If this is a dependency that has failed, I suppose `meta.broken = true` should be set there instead.
