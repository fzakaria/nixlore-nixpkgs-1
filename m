From: "tejing1" <tejing1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] buildFHSEnv, steam: various fixes
Date: Sat, 09 Dec 2023 05:56:50 +0000
Message-ID: <273068.c1848253010@nixpkgs.nixlore.dev>
In-Reply-To: <273068@nixpkgs.nixlore.dev>
References: <273068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273068#issuecomment-1848253010
X-GitHub-Login: tejing1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not particularly happy with that `extraBwrapArgs-modified` thing, but it's a lexical scoping minefield trying to alter that variable before passing it on :grimacing:. Happy to hear about any better ways to do it.
