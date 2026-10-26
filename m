From: "0x4bs3nt" <0x4bs3nt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zen-browser: init at 1.23.4b
Date: Mon, 26 Oct 2026 07:51:20 +0000
Message-ID: <363992.c6410947053@nixpkgs.nixlore.dev>
In-Reply-To: <363992@nixpkgs.nixlore.dev>
References: <363992@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363992#issuecomment-6410947053
X-GitHub-Login: 0x4bs3nt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> May be a dumb question, but why not just download the tar from the latest release and call it a day? Why the need to build from source?
> 
> Because from a quick scan: 1, you are missing some PGO intrumentation and 2, you are just packaging en_US language packs

My requested changes in this PR that are already implemented in my own PR #578360 include all 41 locales and PGO.
