From: "n8henrie" <n8henrie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ollama: fix tests in darwin sandbox
Date: Thu, 24 Apr 2025 17:39:01 +0000
Message-ID: <401214.c2828374015@nixpkgs.nixlore.dev>
In-Reply-To: <401214@nixpkgs.nixlore.dev>
References: <401214@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401214#issuecomment-2828374015
X-GitHub-Login: n8henrie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@winterqt -- thanks so much for this. It builds with sandbox relaxed, just getting some weird SSL errors with nixpkgs-review.

If you have a minute, I'd love to hear your process for debugging this -- I presume just looking at console errors and iteratively relaxing the sandbox profile?
