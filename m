From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] softether: fix build for GCC 14
Date: Wed, 22 Jan 2025 19:14:53 +0000
Message-ID: <375656.c2608067640@nixpkgs.nixlore.dev>
In-Reply-To: <375656@nixpkgs.nixlore.dev>
References: <375656@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375656#issuecomment-2608067640
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It only matters for cross builds or if you set `strictDeps = true`. (#178468)
The current default (`strictDeps = false`) means you got the builder shell before.
