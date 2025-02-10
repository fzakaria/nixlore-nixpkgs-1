From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Tracking: Migrate from PCRE to PCRE2
Date: Mon, 10 Feb 2025 06:19:53 +0000
Message-ID: <356387.c2647016656@nixpkgs.nixlore.dev>
In-Reply-To: <356387@nixpkgs.nixlore.dev>
References: <356387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/356387#issuecomment-2647016656
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Nim is not using PCRE2 yet. If necessary we can remove `pcre` from the compiler closure and require downstream packages to explicitly provide an old `pcre` library if they need it. https://github.com/nim-lang/Nim/issues/23668
