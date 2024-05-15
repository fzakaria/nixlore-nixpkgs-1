From: "nevivurn" <nevivurn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wayland: fix build
Date: Wed, 15 May 2024 13:29:19 +0000
Message-ID: <311819.c2112535567@nixpkgs.nixlore.dev>
In-Reply-To: <311819@nixpkgs.nixlore.dev>
References: <311819@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311819#issuecomment-2112535567
X-GitHub-Login: nevivurn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The virtualbox test failure was addressed in #311689. As far as I can tell, this PR doesn't fix the build, it still requires the bb99280c9c4e56e427522b5689f56527db3a1280 commit.
