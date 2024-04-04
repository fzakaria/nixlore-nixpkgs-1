From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib: add xor
Date: Thu, 04 Apr 2024 15:43:13 +0000
Message-ID: <301556.c2037558335@nixpkgs.nixlore.dev>
In-Reply-To: <301556@nixpkgs.nixlore.dev>
References: <301556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301556#issuecomment-2037558335
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`xor` is the same as `!=` for booleans, so we don't even need a new `lib` function :D
