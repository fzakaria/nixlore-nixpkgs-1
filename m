From: "diniamo" <diniamo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ananicy-cpp: support double-wrapped packages
Date: Sun, 06 Jul 2025 17:37:43 +0000
Message-ID: <422841.c3042287960@nixpkgs.nixlore.dev>
In-Reply-To: <422841@nixpkgs.nixlore.dev>
References: <422841@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/422841#issuecomment-3042287960
X-GitHub-Login: diniamo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There is no Regex currently - I've already taken a look, and it's kinda annoying to implement this, since it requires fiddling with pcre2 in C++, which I'm not too familiar with. I also do everything to avoid double wrapping in my config, so I don't really have a use-case for this.

If you do still implement it, the regex should look like this: `^\.(.+)-wrapped_*$`
