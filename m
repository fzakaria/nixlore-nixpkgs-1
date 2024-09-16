From: "ghpzin" <ghpzin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tests/freetube: fix ocr
Date: Mon, 16 Sep 2024 19:57:01 +0000
Message-ID: <342383.c2353797212@nixpkgs.nixlore.dev>
In-Reply-To: <342383@nixpkgs.nixlore.dev>
References: <342383@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342383#issuecomment-2353797212
X-GitHub-Login: ghpzin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

From ofborg run:
https://logs.ofborg.org/?attempt_id=8a39415a-7011-4e0b-b745-dc941bf1b047&key=nixos%2Fnixpkgs.342383
```text
(finished: waiting for Data Settings to appear on screen, in 26.97 seconds)
```
it seems to cut it very short with current 30 seconds timeout.
Increased it to 60 seconds.
