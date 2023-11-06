From: "pinpox" <pinpox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: rsync segfaults with `*** buffer overflow detected ***: terminated `
Date: Mon, 06 Nov 2023 12:42:05 +0000
Message-ID: <265014.c1794733986@nixpkgs.nixlore.dev>
In-Reply-To: <265014@nixpkgs.nixlore.dev>
References: <265014@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/265014#issuecomment-1794733986
X-GitHub-Login: pinpox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@splack I can confirm your flake works. The `rsync-test` gives me the overflow error, while `rsync-test-soft` works properly. I havn't been able to get it to work on my system configuration yet though.

Since the cause of the error seems clear or is at least reproducible, how can we properly fix this? A workaround is nice, but I heavily depend on rsync for configuration and deployments and would be in favor of a proper, nixpkgs-wide fix if possible. I can submit PR's if necessary or take further steps to get this fixed, but would need some guidance as I don't really know here to start.
