From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3: add support for netbsd
Date: Tue, 24 Sep 2024 12:39:51 +0000
Message-ID: <344157.c2371159188@nixpkgs.nixlore.dev>
In-Reply-To: <344157@nixpkgs.nixlore.dev>
References: <344157@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344157#issuecomment-2371159188
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's the second time this `psl-make-dafsa` script makes life as a cross-compiler hard...
I think it would be overall useful not depend on python for libcurl and have the script package separately.
