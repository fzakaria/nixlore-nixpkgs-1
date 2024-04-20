From: "cpu" <cpu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rustls-ffi: 0.10.0 -> 0.13.0
Date: Sat, 20 Apr 2024 21:00:48 +0000
Message-ID: <305391.c2067779983@nixpkgs.nixlore.dev>
In-Reply-To: <305391@nixpkgs.nixlore.dev>
References: <305391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305391#issuecomment-2067779983
X-GitHub-Login: cpu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Everything has been fixed, curl builds with rustls and it looks OK 👍

Nice work! 

I'm reading [the diff](https://github.com/NixOS/nixpkgs/compare/bcf3076a41e68866f980201f6d567d10376119b5..dac547e0a199a6cd8a8abe66d3e620e8d2d5f547) and wondering what the key fix was, conditionally adding `autoreconfHook` to the `nativeInputs` when the `patches` are in play?

Edit: Ah, I see you [replied in the other thread](https://github.com/NixOS/nixpkgs/pull/305391#discussion_r1573399878) to confirm.
