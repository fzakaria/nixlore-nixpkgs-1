From: "0x7375" <0x7375@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] add nixos/ly module and package update
Date: Sun, 26 May 2024 14:58:02 +0000
Message-ID: <297434.c2132250747@nixpkgs.nixlore.dev>
In-Reply-To: <297434@nixpkgs.nixlore.dev>
References: <297434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/297434#issuecomment-2132250747
X-GitHub-Login: 0x7375
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think the module is missing a new default value for `term_restore_cursor_cmd`, default value: [default](https://github.com/fairyglade/ly/blob/7506d6a7d5ce841ee8c24e5b3eaa930681a39199/res/config.ini#L129)
