From: "misuzu" <misuzu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libcdio: revert "use fetchFromGitHub", fixes cross
Date: Sun, 04 May 2025 10:11:24 +0000
Message-ID: <404064.c2849125357@nixpkgs.nixlore.dev>
In-Reply-To: <404064@nixpkgs.nixlore.dev>
References: <404064@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404064#issuecomment-2849125357
X-GitHub-Login: misuzu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Found the reason it fails to cross compile, the man page generator is trying to execute the build binaries to get the output from --help and --version into the manage. Fixed in #404076

Thank you!
