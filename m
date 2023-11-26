From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] otus-lisp: 2.4 -> 2.5
Date: Sun, 26 Nov 2023 22:48:20 +0000
Message-ID: <270157.c1826927011@nixpkgs.nixlore.dev>
In-Reply-To: <270157@nixpkgs.nixlore.dev>
References: <270157@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270157#issuecomment-1826927011
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I would have used `hash` instead of `sha256`, replaced `rec` with the finalpatternbut it's fine. If you want to do it within this PR, let me know.
