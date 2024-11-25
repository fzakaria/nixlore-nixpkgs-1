From: "FredeHoey" <FredeHoey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: vscode-fhs - ldconfig warnings
Date: Mon, 25 Nov 2024 12:03:17 +0000
Message-ID: <352717.c2497830171@nixpkgs.nixlore.dev>
In-Reply-To: <352717@nixpkgs.nixlore.dev>
References: <352717@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/352717#issuecomment-2497830171
X-GitHub-Login: FredeHoey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I get this error too for each compiler invocation inside and FHS. When building large C++ projects or yocto images this completely drowns out useful compiler info. @K900 is there any chance we can consider @SuperSandro2000's solution if there is no real fix?
