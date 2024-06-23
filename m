From: "chuangzhu" <chuangzhu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "rust: Write config.toml not config"
Date: Sun, 23 Jun 2024 16:48:08 +0000
Message-ID: <321998.c2185149869@nixpkgs.nixlore.dev>
In-Reply-To: <321998@nixpkgs.nixlore.dev>
References: <321998@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321998#issuecomment-2185149869
X-GitHub-Login: chuangzhu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Reverting is just a temporary mediation for the package breakages. You know, the concern #321095 raised

> the latter (.cargo/config) is deprecated (since 1.38?) and is now warning on stderr.

is actually legit: if it throws an warning now, it could raise an error and refuse to build in the next rust release
