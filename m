From: "lolbinarycat" <lolbinarycat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] doc: Fix test in writing-nixos-tests.section.md
Date: Mon, 11 Mar 2024 17:41:04 +0000
Message-ID: <294902.c1989053754@nixpkgs.nixlore.dev>
In-Reply-To: <294902@nixpkgs.nixlore.dev>
References: <294902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294902#issuecomment-1989053754
X-GitHub-Login: lolbinarycat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

is this for python 2 or 3?

i tested with python3 and the correct test would actually be `assert str(np.zeros(4)) == "[0. 0. 0. 0.]"`
