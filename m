From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: buildGoModule: checkPhase is very slow
Date: Thu, 01 Feb 2024 05:49:31 +0000
Message-ID: <285362.c1920562306@nixpkgs.nixlore.dev>
In-Reply-To: <285362@nixpkgs.nixlore.dev>
References: <285362@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/285362#issuecomment-1920562306
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Maybe something like `xargs -P $NIX_JOBS ...` would help to parallelize.
