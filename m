From: "computerdane" <computerdane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] universal-pidff: 0.0.12 -> 0.1.0
Date: Wed, 05 Feb 2025 20:02:05 +0000
Message-ID: <378723.c2637908973@nixpkgs.nixlore.dev>
In-Reply-To: <378723@nixpkgs.nixlore.dev>
References: <378723@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378723#issuecomment-2637908973
X-GitHub-Login: computerdane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Seems to fail building on 6.13.1 libre kernel due to missing `linux/minmax.h`.

do you know what we do about this? is there a way to restrict the package to certain kernels or to mark it as broken on systems running that kernel?
