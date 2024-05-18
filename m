From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git-credential-keepassxc: fix build on darwin
Date: Sat, 18 May 2024 23:16:29 +0000
Message-ID: <312508.c2119026829@nixpkgs.nixlore.dev>
In-Reply-To: <312508@nixpkgs.nixlore.dev>
References: <312508@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312508#issuecomment-2119026829
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

hmm, i thought that the overrideSDK rewrite https://github.com/NixOS/nixpkgs/pull/287609 fixed it but from looking at the PR comment it states that rustPlatform still needs some attention.
