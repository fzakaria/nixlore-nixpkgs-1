From: "igo95862" <igo95862@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] bubblejail: init at 0.9.4.1
Date: Thu, 16 Jan 2025 14:24:52 +0000
Message-ID: <373790.c2595868273@nixpkgs.nixlore.dev>
In-Reply-To: <373790@nixpkgs.nixlore.dev>
References: <373790@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373790#issuecomment-2595868273
X-GitHub-Login: igo95862
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also I wonder if the `-I` flag needs to be removed from the shebang.

I added it so that the unwanted Python modules would not load from current directory but it might be interfering with how NixOS adds extra `sys.path`.

https://github.com/igo95862/bubblejail/blob/047d1b8108016e3846aafea92671f0f881845126/tools/meson.build#L16
