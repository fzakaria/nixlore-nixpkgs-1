From: "jesskay" <jesskay@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python313Packages.brother-ql: 0.11.2 -> 0.11.3
Date: Sat, 25 Jan 2025 19:23:00 +0000
Message-ID: <376235.c2614073001@nixpkgs.nixlore.dev>
In-Reply-To: <376235@nixpkgs.nixlore.dev>
References: <376235@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376235#issuecomment-2614073001
X-GitHub-Login: jesskay
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Closing this for now while I look into build breaking on Python 3.13 (I tested, but it looks like something about however exactly I did that ended up actually picking up the 3.12 package despite me intending to test 3.13).
