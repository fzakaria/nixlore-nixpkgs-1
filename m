From: "presto8" <presto8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/xss-lock: add warning for startx
Date: Tue, 11 Jun 2024 22:13:16 +0000
Message-ID: <310880.c2161690580@nixpkgs.nixlore.dev>
In-Reply-To: <310880@nixpkgs.nixlore.dev>
References: <310880@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310880#issuecomment-2161690580
X-GitHub-Login: presto8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@rnhmjoj, I was able to use xss-lock but not with the nixos built-in service. It just wouldn't lock. The service would start, but running "loginctl lock-session" would not lock.

I did try various things with the DISPLAY but not specifically the commands you suggested. Let me try again and report back!
