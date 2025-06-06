From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Bootstrap go from source
Date: Fri, 06 Jun 2025 10:18:44 +0000
Message-ID: <277244.c2948790033@nixpkgs.nixlore.dev>
In-Reply-To: <277244@nixpkgs.nixlore.dev>
References: <277244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/277244#issuecomment-2948790033
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As an unscientific data point (from running with `allowNonSource = false` for a while), `go` seems to be one of the most commonly found dependencies not built from source. I think it would be valuable to do the source bootstrap on platforms where that is possible.

At the same time I appreciate that this will increase complexity and maintainer burden, and as long as the current maintainer team does not feel comfortable with it we shouldn't do it. I just wanted to share that I would consider it valuable if at some point we do find the bandwidth ;) .
