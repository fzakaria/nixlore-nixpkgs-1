From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] darktable: fix updateScript, use fetchFromGitHub, 5.0.0 -> 5.1.0
Date: Tue, 24 Dec 2024 02:38:49 +0000
Message-ID: <367780.c2560559919@nixpkgs.nixlore.dev>
In-Reply-To: <367780@nixpkgs.nixlore.dev>
References: <367780@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367780#issuecomment-2560559919
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I had the same idea of using `fetchFromGitHub` instead of `fetchurl`. However, the GitHub release archive (obtained with `fetchurl` contains extra c code to generate the version information.
It is not present when doing a `git clone`. I ended up falling back to `fetchurl`.
