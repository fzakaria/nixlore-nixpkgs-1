From: "lolbinarycat" <lolbinarycat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `patchShebang` gives wrong results for `env -S`
Date: Thu, 22 Feb 2024 03:28:19 +0000
Message-ID: <286626.c1958590706@nixpkgs.nixlore.dev>
In-Reply-To: <286626@nixpkgs.nixlore.dev>
References: <286626@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/286626#issuecomment-1958590706
X-GitHub-Login: lolbinarycat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

yeah, looks like there's several bugs here due to lack of testing with `env -S`

most of these bugs only manifest when there is additional user error (producing garbage output instead of crashing is defiantly still a bug), but some bugs happen even when the program is given valid input
