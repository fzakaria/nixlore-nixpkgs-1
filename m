From: "vifino" <vifino@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sdcc: 4.2.0 -> 4.4.0
Date: Thu, 04 Jan 2024 12:13:15 +0000
Message-ID: <265651.c1876998821@nixpkgs.nixlore.dev>
In-Reply-To: <265651@nixpkgs.nixlore.dev>
References: <265651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265651#issuecomment-1876998821
X-GitHub-Login: vifino
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey @yorickvP! It's been a while.

libfx2 got one of two changes - but my [simple fix](https://github.com/whitequark/libfx2/commit/b83200466dbed5fbb6fcf6c6f3bbec37121e97de) for the second issue (sdcc dropping pre-GCC 3.0 preprocessor syntax) was not to upstream standards.

I couldn't work out how to rewrite the makefiles to make it more compatible or less hacky.
