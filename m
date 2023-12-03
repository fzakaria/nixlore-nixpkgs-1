From: "bbjubjub2494" <bbjubjub2494@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chia: drop
Date: Sun, 03 Dec 2023 22:27:15 +0000
Message-ID: <270254.c1837619780@nixpkgs.nixlore.dev>
In-Reply-To: <270254@nixpkgs.nixlore.dev>
References: <270254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270254#issuecomment-1837619780
X-GitHub-Login: bbjubjub2494
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi @meebey, nice to know someone else is using this. So in short, what happens with chia is a mix of different things. Most often, it depends on newer package versions that the ones in `master`, so I would forward-port them, but that risks breaking something else. There's also always something unexpected that I have to go and debug. I don't think upstream can do much about it because their development style of bumping dependencies very often and having a lot of them is justified, and Nixpkgs's approach of manually and slowly bumping python modules is also justified, they are just incompatible.

I have been working on [`chia.nix`](https://github.com/lourkeur/chia.nix) as I said, and if the trust assumption is ok with you, you can get 1.8.2 or 1.8.3-rc1 right now, and more recent versions soon (tm)
