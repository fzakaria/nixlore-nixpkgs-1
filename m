From: "soispha" <soispha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] redlib: init at 0.31.0
Date: Sun, 31 Mar 2024 12:10:52 +0000
Message-ID: <292645.c2028685074@nixpkgs.nixlore.dev>
In-Reply-To: <292645@nixpkgs.nixlore.dev>
References: <292645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292645#issuecomment-2028685074
X-GitHub-Login: soispha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The NixOS test in this pr somehow failed to test, if changing the package for the `libreddit` module even works (it does not). I've opened a follow up pr that changes the `libreddit` services so it does: #300463.
