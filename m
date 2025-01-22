From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] softether: fix build for GCC 14
Date: Wed, 22 Jan 2025 21:15:29 +0000
Message-ID: <375656.c2608286103@nixpkgs.nixlore.dev>
In-Reply-To: <375656@nixpkgs.nixlore.dev>
References: <375656@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375656#issuecomment-2608286103
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I tried setting strictDeps to true, but that did not change the output for me.

Yes it only mattered before, when you did not have `bash` in buildInputs.

#!/bin/sh (or similar) is what is provided upstream, we patch it to use our bash.
