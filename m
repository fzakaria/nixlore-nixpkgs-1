From: "kanashimia" <kanashimia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] linuxPackages.nvidiaPackages.beta: 555.52.04 -> 560.28.03
Date: Sun, 04 Aug 2024 14:07:50 +0000
Message-ID: <329450.c2267556664@nixpkgs.nixlore.dev>
In-Reply-To: <329450@nixpkgs.nixlore.dev>
References: <329450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329450#issuecomment-2267556664
X-GitHub-Login: kanashimia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > This breaks OpenCL and libva again for me (previously #325376 and #325378).
> 
> Looks like setting `open = false` fixes it.

It needs to be addressed before next release somehow, as it is with this PR having open by default will break every setup that uses pre-turing nvidia cards, users may not even notice problems immediately.
