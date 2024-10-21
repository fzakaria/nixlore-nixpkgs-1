From: "mksafavi" <mksafavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] turnon: init at 1.6.1
Date: Mon, 21 Oct 2024 16:50:11 +0000
Message-ID: <350284.c2427225174@nixpkgs.nixlore.dev>
In-Reply-To: <350284@nixpkgs.nixlore.dev>
References: <350284@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350284#issuecomment-2427225174
X-GitHub-Login: mksafavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not sure how we can build this.
It expects `glib 2.81` but in nixpkgs the latest version is `2.80`
It's running:
`pkg-config --libs --cflags gio-2.0 gio-2.0 >= 2.81`
