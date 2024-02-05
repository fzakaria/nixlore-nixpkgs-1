From: "Leixb" <Leixb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Rustdesk client not available on aarch64-darwin cause xdotool not on this platform
Date: Mon, 05 Feb 2024 17:55:48 +0000
Message-ID: <284743.c1927621483@nixpkgs.nixlore.dev>
In-Reply-To: <284743@nixpkgs.nixlore.dev>
References: <284743@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/284743#issuecomment-1927621483
X-GitHub-Login: Leixb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Currently, `libsciter` is only packaged for linux, so fixing the issue with `xdotool` would not fix the problem.

However, rustdesk is moving away from libsciter and using flutter. I would advise you to try `rustdesk-flutter` from #286129 and see if it works on darwin.
