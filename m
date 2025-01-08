From: "antifuchs" <antifuchs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Default systemd units' stopIfChanged to a smarter value
Date: Wed, 08 Jan 2025 17:56:45 +0000
Message-ID: <372191.c2578291689@nixpkgs.nixlore.dev>
In-Reply-To: <372191@nixpkgs.nixlore.dev>
References: <372191@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372191#issuecomment-2578291689
X-GitHub-Login: antifuchs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sounds like this isn't going to be viable, as knowing if `ExecStop` is set for a unit isn't in the books for stuff like `systemd.packages`. Closing this, and setting stopIfChanged for the units that I know need it, then we can see about adding this to stc instead.
