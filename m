From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] gittyup: Fix build with GCC 14
Date: Wed, 08 Jan 2025 13:04:20 +0000
Message-ID: <372123.c2577624925@nixpkgs.nixlore.dev>
In-Reply-To: <372123@nixpkgs.nixlore.dev>
References: <372123@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372123#issuecomment-2577624925
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Build looks mostly good https://paste.fliegendewurst.eu/d4-v4d.log#L2789

I enabled strictDeps by default. Would be good to move cmark to nativeBuildInputs so it doesn't break in that configuration.
