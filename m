From: "afh" <afh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnulib: Fix path to perl in prefix-gnulib-mk
Date: Sun, 23 Jun 2024 19:04:14 +0000
Message-ID: <274161.c2185271919@nixpkgs.nixlore.dev>
In-Reply-To: <274161@nixpkgs.nixlore.dev>
References: <274161@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/274161#issuecomment-2185271919
X-GitHub-Login: afh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Maybe it's alright to skip/disable the update-copyright test since:
> It is important to have self tests for programs like that, but it's not as important that they run properly on non-development platforms.
— https://lists.nongnu.org/archive/html/bug-gnulib/2011-11/msg00320.html

What do people think?
