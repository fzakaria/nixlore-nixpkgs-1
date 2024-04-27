From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] darwin.libiconv: 50 -> 99 and move to pkgs/by-name
Date: Sat, 27 Apr 2024 21:32:18 +0000
Message-ID: <301354.c2081188190@nixpkgs.nixlore.dev>
In-Reply-To: <301354@nixpkgs.nixlore.dev>
References: <301354@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301354#issuecomment-2081188190
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Saw you talking to infinisil about role.bash, did you end up finding a good resolution?

I passthru libiconvReal’s `setupHook` and use it in libiconv-darwin. libiconvReal isn’t in `by-name`, so it get to cheat for now. I’ll let whoever ends up moving it deal with how to handle `role.bash` if/when it’s moved there.
