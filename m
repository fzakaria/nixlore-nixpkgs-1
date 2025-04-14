From: "ddelabru" <ddelabru@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cd2netmd-gui: init at 2.1.4
Date: Mon, 14 Apr 2025 13:58:22 +0000
Message-ID: <398002.c2801809422@nixpkgs.nixlore.dev>
In-Reply-To: <398002@nixpkgs.nixlore.dev>
References: <398002@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398002#issuecomment-2801809422
X-GitHub-Login: ddelabru
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@dcherednik, this pull request would package atracdenc for the Nix package manager. I opted to use an "unstable" commit for this because the latest git tag (0.1.1) was not compiling without various `#include` fixes that have been applied in more recent commits.
