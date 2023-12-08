From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "systemd: enable debug info"
Date: Fri, 08 Dec 2023 16:53:47 +0000
Message-ID: <272947.c1847519635@nixpkgs.nixlore.dev>
In-Reply-To: <272947@nixpkgs.nixlore.dev>
References: <272947@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272947#issuecomment-1847519635
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I didn't have an aarch64 builder around *right now*, and wasn't sure if it's also regressed there or not, for example.

As I said, happy to review another PR adding it for known-good platforms (and/or fixing separateDebugInfo).
