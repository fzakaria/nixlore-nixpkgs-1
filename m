From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ghcWithPackages: check for existence of dylib dir before find
Date: Sun, 08 Jun 2025 10:30:23 +0000
Message-ID: <414242.c2953897779@nixpkgs.nixlore.dev>
In-Reply-To: <414242@nixpkgs.nixlore.dev>
References: <414242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414242#issuecomment-2953897779
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well we can't easily expand pkgroot so it's only natural that it would fail.
