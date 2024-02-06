From: "konst-aa" <konst-aa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ssl-proxy: 0.2.7 -> 0.2.7-unstable-2024-02-05
Date: Tue, 06 Feb 2024 00:35:06 +0000
Message-ID: <286592.c1928564921@nixpkgs.nixlore.dev>
In-Reply-To: <286592@nixpkgs.nixlore.dev>
References: <286592@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286592#issuecomment-1928564921
X-GitHub-Login: konst-aa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just realized that I forgot to remove the `fetchFromGithub` dependency, I will do that when I get home. Also, is it reasonable to use `fetchGit` here?
