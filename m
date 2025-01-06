From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] R: fix and enable strictDeps
Date: Mon, 06 Jan 2025 08:37:54 +0000
Message-ID: <366755.c2572570818@nixpkgs.nixlore.dev>
In-Reply-To: <366755@nixpkgs.nixlore.dev>
References: <366755@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366755#issuecomment-2572570818
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

By the way, shouldn't the static parameter default to `stdenv.hostPlatform.isStatic` (and not just `false`)?
