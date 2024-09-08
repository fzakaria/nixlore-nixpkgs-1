From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fonts broken for some applications
Date: Sun, 08 Sep 2024 16:57:07 +0000
Message-ID: <338933.c2336752935@nixpkgs.nixlore.dev>
In-Reply-To: <338933@nixpkgs.nixlore.dev>
References: <338933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/338933#issuecomment-2336752935
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is this issue the reason why `mono` font is (was?) no longer an alias for `monospace`? I just updated today (using nixos-unstable) and Rofi (which uses `mono` instead of `monospace`) now falls back to sans-serif
