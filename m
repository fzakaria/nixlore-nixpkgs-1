From: "Cloudef" <Cloudef@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ncdu on Darwin unexpectedly depends on zig as runtime input
Date: Thu, 23 May 2024 10:08:52 +0000
Message-ID: <299680.c2126727310@nixpkgs.nixlore.dev>
In-Reply-To: <299680@nixpkgs.nixlore.dev>
References: <299680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/299680#issuecomment-2126727310
X-GitHub-Login: Cloudef
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just curious but what's the output of `strings /path/to/zf | grep /zig/store/path` without the remove-references-to
The references can still happen on newer zigs, but I think only in cases you are actually linking against C code
