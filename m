From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] various: remove left-over rtc_cmos rootModule
Date: Wed, 27 Nov 2024 14:21:01 +0000
Message-ID: <359416.r2465172502@nixpkgs.nixlore.dev>
In-Reply-To: <359416@nixpkgs.nixlore.dev>
References: <359416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359416#pullrequestreview-2465172502
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I also built the tests listed.

If there is a likely break in production, it'll come from changing `nixos/modules/system/boot/kernel.nix`, I bet. But we ought to jiggle these defaults from time to time just to see what falls out, as a matter of not ossifying things, and this is as well-thought-out a change as I think we can hope for.

Reviewed-by: philiptaron <philiptaron@users.noreply.github.com>
