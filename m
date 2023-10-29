From: "cyclic-pentane" <cyclic-pentane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] freetube: fix build, use latest electron
Date: Sun, 29 Oct 2023 11:29:04 +0000
Message-ID: <264084.c1784074969@nixpkgs.nixlore.dev>
In-Reply-To: <264084@nixpkgs.nixlore.dev>
References: <264084@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264084#issuecomment-1784074969
X-GitHub-Login: cyclic-pentane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We originally pinned this to electron_22 to avoid mismatches with upstream, see https://github.com/NixOS/nixpkgs/pull/252061. Upstream is on 27.0.2 now, so could you pin this to `electron_27` instead of `electron` please?
