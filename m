From: "euank" <euank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] anki: 25.02.5 -> 25.07.5
Date: Sun, 24 Aug 2025 11:28:32 +0000
Message-ID: <425219.c3218034766@nixpkgs.nixlore.dev>
In-Reply-To: <425219@nixpkgs.nixlore.dev>
References: <425219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425219#issuecomment-3218034766
X-GitHub-Login: euank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, yup, I believe that compilation error is from rebasing on a newer nixpkgs, which pulled in rust 1.89 where that fails to compile.

I've got an upstream PR to fix that, and I can easily enough backport that patch as well https://github.com/ankitects/anki/pull/4287

I'll backport that shortly and verify it fixes compilation.
