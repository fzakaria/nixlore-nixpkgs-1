From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kitty: Re-enable some tests
Date: Fri, 04 Oct 2024 03:02:45 +0000
Message-ID: <338070.c2392704764@nixpkgs.nixlore.dev>
In-Reply-To: <338070@nixpkgs.nixlore.dev>
References: <338070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338070#issuecomment-2392704764
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The issue with nanoseconds truncated in tests apparently is due to old Apple SDK used to build in nixpkgs that does not have `utimensat`? https://github.com/NixOS/nixpkgs/issues/143987#issuecomment-955749038
