From: "r-vdp" <r-vdp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bcache-tools: fix udev patch to use bash from explicit path
Date: Mon, 21 Oct 2024 09:51:35 +0000
Message-ID: <350030.c2426183363@nixpkgs.nixlore.dev>
In-Reply-To: <350030@nixpkgs.nixlore.dev>
References: <350030@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350030#issuecomment-2426183363
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@bjornfor since the actual issue was due to a misconfiguration on @pimeys end, I don't think that there's much more to include in the commit message.
However, I still think that it's the right thing to do to have a fully-qualified path in the udev rule instead of relying on the presence of `/bin/sh`, so I'd still like to get this change in.

Do you agree?
