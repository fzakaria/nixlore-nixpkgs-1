From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openrefine: init at 3.7.7
Date: Sat, 03 Feb 2024 22:04:29 +0000
Message-ID: <265959.c1925466963@nixpkgs.nixlore.dev>
In-Reply-To: <265959@nixpkgs.nixlore.dev>
References: <265959@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265959#issuecomment-1925466963
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Please don't merge with CI failing. It's not a big problem in this case, but new packages should use `pkgs/by-name` now, that's what the CI failure is for :)
