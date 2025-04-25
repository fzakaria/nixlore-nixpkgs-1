From: "jerith666" <jerith666@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: lolcat: `Source locally installed gems is ignoring because it is missing extensions`
Date: Fri, 25 Apr 2025 16:39:39 +0000
Message-ID: <400243.c2830899718@nixpkgs.nixlore.dev>
In-Reply-To: <400243@nixpkgs.nixlore.dev>
References: <400243@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/400243#issuecomment-2830899718
X-GitHub-Login: jerith666
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hm, okay.

Based on that, I poked around a bit and found https://github.com/ruby/ruby/commit/3fdf0e7e6deee8a275869c1ced389f6e4d9975ea and https://github.com/rubygems/rubygems/pull/8104.

These do seem to be bumping this message up from `debug` to `warn`.  But AFAICT the former was introduced in ruby 3.4.0, not ruby 3.4.3.
