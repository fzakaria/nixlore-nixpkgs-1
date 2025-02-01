From: "justinkb" <justinkb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Mathematica: `webdoc = false` is broken?
Date: Sat, 01 Feb 2025 09:42:16 +0000
Message-ID: <376429.c2628878894@nixpkgs.nixlore.dev>
In-Reply-To: <376429@nixpkgs.nixlore.dev>
References: <376429@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/376429#issuecomment-2628878894
X-GitHub-Login: justinkb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Turns out the newer installers bundle a separate documentation installer that our generic.nix never ran.
