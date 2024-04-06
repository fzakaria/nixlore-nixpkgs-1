From: "lolbinarycat" <lolbinarycat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kubernetes-helm-mapkubeapis: init at 0.4.1
Date: Sat, 06 Apr 2024 00:59:27 +0000
Message-ID: <301933.r1984407265@nixpkgs.nixlore.dev>
In-Reply-To: <301933@nixpkgs.nixlore.dev>
References: <301933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301933#pullrequestreview-1984407265
X-GitHub-Login: lolbinarycat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

looks pretty good, but there's a few issues:
1. interpolating pname (expecially into `repo`) is discouraged
2. `with lib` is a bit controversial, and can sometimes cause issues (in one case the version of a package was accidentally replaced with the version of nixpkgs itself).
