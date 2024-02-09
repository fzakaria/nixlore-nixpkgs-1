From: "dasj19" <dasj19@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] tor: disabled tests on aarch32
Date: Fri, 09 Feb 2024 18:03:04 +0000
Message-ID: <286792.c1936375737@nixpkgs.nixlore.dev>
In-Reply-To: <286792@nixpkgs.nixlore.dev>
References: <286792@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286792#issuecomment-1936375737
X-GitHub-Login: dasj19
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@prusnak thanks for checking and feedback. I added a new commit that deals with removing the darwin/aarch64 rule from `doCheck`.
