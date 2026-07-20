From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: inkscape: TexText fail to detect GUI library
Date: Mon, 20 Jul 2026 10:14:39 +0000
Message-ID: <384042.c5021129641@nixpkgs.nixlore.dev>
In-Reply-To: <384042@nixpkgs.nixlore.dev>
References: <384042@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/384042#issuecomment-5021129641
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the analysis, and sorry about leaving this hanging around!

I don't quite understand why it's checking for versions using a subcommand, but it seems like it's been like this since forever. It'd be neat to 'fix' this upstream but I'm fine with your workaround as well, would appreciate a PR!
