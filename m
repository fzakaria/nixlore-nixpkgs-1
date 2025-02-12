From: "autra" <autra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] openexr: change default version from 2 to 3
Date: Wed, 12 Feb 2025 09:58:36 +0000
Message-ID: <367406.c2653200540@nixpkgs.nixlore.dev>
In-Reply-To: <367406@nixpkgs.nixlore.dev>
References: <367406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367406#issuecomment-2653200540
X-GitHub-Login: autra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This one is today mainly blocked by #375774 . However, there are a few problematic packages that won't get ported to openexr 3 without upstream actions. I'm then wondering if it is possible to remove openexr2? Maybe we can keep it, but make openexr3 the default and mark openexr2 as insecure? Would it be a good way to move forward?
