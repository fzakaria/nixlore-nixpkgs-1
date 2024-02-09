From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] curl: 8.5.0 -> 8.6.0, build with libpsl
Date: Fri, 09 Feb 2024 15:40:19 +0000
Message-ID: <285295.c1936151005@nixpkgs.nixlore.dev>
In-Reply-To: <285295@nixpkgs.nixlore.dev>
References: <285295@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285295#issuecomment-1936151005
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The search paths (`-I`, `-L`) should be fine unless the headers are under a subdirectory or something.  What you need to do is force the libraries to be linked: `-lunistring -lidn2`.

Can you link to discussion with upstream?
