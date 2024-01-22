From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pmix: split outputs to out and dev
Date: Mon, 22 Jan 2024 15:16:50 +0000
Message-ID: <282034.c1904221529@nixpkgs.nixlore.dev>
In-Reply-To: <282034@nixpkgs.nixlore.dev>
References: <282034@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/282034#issuecomment-1904221529
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> PS: In the container use case, will you need the $pmix/bin directory? Is having pmix and pmix-libs instead of pmix and pmix-dev an option?

I won't need the binaries, but it's also probably harder to separate the binaries due to the cyclic references. We should explore that in subsequent PRs
