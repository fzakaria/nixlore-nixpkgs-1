From: "Nobody-alias-N" <Nobody-alias-N@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] softether: fix build for GCC 14
Date: Wed, 22 Jan 2025 21:38:21 +0000
Message-ID: <375656.c2608323811@nixpkgs.nixlore.dev>
In-Reply-To: <375656@nixpkgs.nixlore.dev>
References: <375656@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375656#issuecomment-2608323811
X-GitHub-Login: Nobody-alias-N
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Yes it only mattered before, when you did not have `bash` in buildInputs.
> 
> #!/bin/sh (or similar) is what is provided upstream, we patch it to use our bash.

Thank you soo much!
