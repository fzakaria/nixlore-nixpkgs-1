From: "ashleyghooper" <ashleyghooper@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] etlegacy: refactor
Date: Sun, 07 Apr 2024 07:06:41 +0000
Message-ID: <296713.c2041344091@nixpkgs.nixlore.dev>
In-Reply-To: <296713@nixpkgs.nixlore.dev>
References: <296713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296713#issuecomment-2041344091
X-GitHub-Login: ashleyghooper
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> OK. I guess that issue was there even before this PR then ?

I don't think so. The desktop files worked for me previously with the version in stable  (you can refer to our previous discussion [here](https://github.com/NixOS/nixpkgs/pull/250249#discussion_r1299339386)).

The issue seems to be related to the splitting of the package. I think it's that the per-arch binaries don't land in their corresponding instances of the `etlegacy` package, which are the only packages that put things where they'll be found in `$PATH`.

> I'll try and provide a fix later today.

No rush. Enjoy your weekend! :)
