From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] vorbisgain: Fix build with GCC 14
Date: Wed, 08 Jan 2025 07:57:30 +0000
Message-ID: <372004.r2536300752@nixpkgs.nixlore.dev>
In-Reply-To: <372004@nixpkgs.nixlore.dev>
References: <372004@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372004#pullrequestreview-2536300752
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

The `patchPhase` override is both redundant and would have prevented your patches from applying :+1:

Reviewed-by: FliegendeWurst <FliegendeWurst@users.noreply.github.com>
