From: "marcin-serwin" <marcin-serwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] SDL2_sound: 2.0.1 -> 2.0.4; modernize
Date: Thu, 26 Jun 2025 18:38:11 +0000
Message-ID: <420257.c3009481062@nixpkgs.nixlore.dev>
In-Reply-To: <420257@nixpkgs.nixlore.dev>
References: <420257@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420257#issuecomment-3009481062
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Might be worthwhile poking that too (checking why no SDL2_sound is needed for dosbox-next)

I'm guessing you meant `dosbox-x`? It uses a [vendored custom fork](https://github.com/joncampbell123/dosbox-x/tree/3077039cdf7b4dab4e33a4765d06dcdec55d4501/src/libs/decoders).
