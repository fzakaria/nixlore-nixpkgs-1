From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.plum-py: unbreak by disabling a test
Date: Wed, 22 Nov 2023 19:58:40 +0000
Message-ID: <269189.c1823432037@nixpkgs.nixlore.dev>
In-Reply-To: <269189@nixpkgs.nixlore.dev>
References: <269189@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269189#issuecomment-1823432037
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

i think the commit message needs to use `python311Packages` rather than `python3Packages` to get ofborg to queue builds.

@ofborg build python311Packages.plum-py
