From: "tulilirockz" <tulilirockz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] writers: support for more writers
Date: Mon, 15 Jan 2024 13:45:50 +0000
Message-ID: <281039.c1892206550@nixpkgs.nixlore.dev>
In-Reply-To: <281039@nixpkgs.nixlore.dev>
References: <281039@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281039#issuecomment-1892206550
X-GitHub-Login: tulilirockz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you very much for the help! I was doing it backwards, running `nix-build -A writers.tests`, lol! So, apparently the pypy tests are broken because of [this issue](https://github.com/NixOS/nixpkgs/issues/39356) so they should be commented out for now indeed! I wonder if the writers themselves should be removed for now, or if just the custom packages functionality should be just removed
