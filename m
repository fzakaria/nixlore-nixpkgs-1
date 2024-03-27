From: "collares" <collares@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] [staging-next] elisp update
Date: Wed, 27 Mar 2024 17:39:13 +0000
Message-ID: <299543.c2023397488@nixpkgs.nixlore.dev>
In-Reply-To: <299543@nixpkgs.nixlore.dev>
References: <299543@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299543#issuecomment-2023397488
X-GitHub-Login: collares
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks! What is the procedure for backporting this to release-23.11? I guess we should only update the package affected by the security fixes (org: 9.6.19 -> 9.6.23?), assuming that doesn't depend on further package updates?
