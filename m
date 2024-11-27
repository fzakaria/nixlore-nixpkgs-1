From: "justinas" <justinas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] alvr: build from source
Date: Wed, 27 Nov 2024 19:20:27 +0000
Message-ID: <308097.c2504627571@nixpkgs.nixlore.dev>
In-Reply-To: <308097@nixpkgs.nixlore.dev>
References: <308097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308097#issuecomment-2504627571
X-GitHub-Login: justinas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I got a new problem with a GTX 1660 TI:

I don't think this is new, we've encountered this before: https://github.com/NixOS/nixpkgs/pull/308097#issuecomment-2269697400 . NVIDIA hardware encoding is broken with this derivation for some reason. Try forcing CPU encoding.
