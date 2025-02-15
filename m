From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: DELETE THIS WRONG ISSUE IF POSSIBLE
Date: Sat, 15 Feb 2025 15:34:23 +0000
Message-ID: <382266.c2660973635@nixpkgs.nixlore.dev>
In-Reply-To: <382266@nixpkgs.nixlore.dev>
References: <382266@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/382266#issuecomment-2660973635
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Use the option I mentioned: `systemd.packages`.

> Yes, I'm not enabling them via `systemctl`.

You wrote a `systemctl enable` command above. As I said, that won't work for any service.
