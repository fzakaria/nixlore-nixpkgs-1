From: "hraban" <hraban@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] sbcl: 2.5.2 -> 2.5.4
Date: Mon, 07 Apr 2025 17:57:43 +0000
Message-ID: <394767.c2784139438@nixpkgs.nixlore.dev>
In-Reply-To: <394767@nixpkgs.nixlore.dev>
References: <394767@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394767#issuecomment-2784139438
X-GitHub-Login: hraban
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think I fixed our downstream patches but there's a different issue I'm running into with `tests/debug.impure.lisp`. Currently seeing if that's a generic failure which exists upstream without our changes, or if it's due to our patches.
