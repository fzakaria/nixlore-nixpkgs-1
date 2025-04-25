From: "keysmashes" <keysmashes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: systemd-run0: PAM failure after successful auth
Date: Fri, 25 Apr 2025 21:28:44 +0000
Message-ID: <361592.c2831462740@nixpkgs.nixlore.dev>
In-Reply-To: <361592@nixpkgs.nixlore.dev>
References: <361592@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/361592#issuecomment-2831462740
X-GitHub-Login: keysmashes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> EDIT: I think this affects screen unlock with `i3lock`.

@dschrempf I've opened https://github.com/NixOS/nixpkgs/issues/401891 to track this, I'm unsure whether it's the same issue. (I think this should _really_ be fixed before 25.05, if at all possible! It would be extremely unfortunate to lock a bunch of people out of their systems on upgrade from 24.11.)
