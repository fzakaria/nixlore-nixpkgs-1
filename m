From: "ulrikstrid" <ulrikstrid@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ollama: Add needed rocm libraries to rocmPath
Date: Thu, 21 Mar 2024 08:30:53 +0000
Message-ID: <297447.c2011629287@nixpkgs.nixlore.dev>
In-Reply-To: <297447@nixpkgs.nixlore.dev>
References: <297447@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/297447#issuecomment-2011629287
X-GitHub-Login: ulrikstrid
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

According to this comment we need rocm v6: https://github.com/ollama/ollama/issues/738#issuecomment-1992837840
Since this at least unblocks the build maybe it's worth merging while we wait for #287846 (which looks good to me).

Is that OK by you @drupol ?
