From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] [staging-next] go_1_21: 1.21.3 -> 1.21.4
Date: Wed, 08 Nov 2023 06:05:40 +0000
Message-ID: <266176.c1801149474@nixpkgs.nixlore.dev>
In-Reply-To: <266176@nixpkgs.nixlore.dev>
References: <266176@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266176#issuecomment-1801149474
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That's security issues only for parsing Windows paths?  I.e. I assume only relevant for executables running on Windows?

If so, maybe nixpkgs go can be used that way, but surely that's not a major use case.  Therefore I'd rather target just `staging`, as I wouldn't see that as urgent.
