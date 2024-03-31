From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Utility suggestion: fetchPatchFromGitHub
Date: Sun, 31 Mar 2024 21:07:59 +0000
Message-ID: <299393.c2028905261@nixpkgs.nixlore.dev>
In-Reply-To: <299393@nixpkgs.nixlore.dev>
References: <299393@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/299393#issuecomment-2028905261
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Short camel-case is typical on Nixpkgs, since it is hard to pass kebab-case variables to shell. `dontUseCmakeConfigure` and friends come to mind.
