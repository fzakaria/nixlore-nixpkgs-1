From: "Kiskae" <Kiskae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nvidia_x11.dc_535: 535.129.03
Date: Mon, 18 Dec 2023 17:45:31 +0000
Message-ID: <273876.c1861170845@nixpkgs.nixlore.dev>
In-Reply-To: <273876@nixpkgs.nixlore.dev>
References: <273876@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273876#issuecomment-1861170845
X-GitHub-Login: Kiskae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh, it looks like this only adds an option to `linuxPackages.nvidiaPackages`, which isn't evaluated by default.

EDIT: also because of the license check it is not visible to ofborg, which makes `nixpkgs-review` ignore it completely.
