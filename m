From: "afh" <afh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: groff: renders weird ~ and ^ characters in man pages under UTF-8, since 1.23
Date: Sun, 03 Dec 2023 18:34:37 +0000
Message-ID: <271810.c1837562719@nixpkgs.nixlore.dev>
In-Reply-To: <271810@nixpkgs.nixlore.dev>
References: <271810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/271810#issuecomment-1837562719
X-GitHub-Login: afh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the excellent bug report and bringing this to attention, @bryango, I'll have a closer look. I'd like to check back with groff folks about the motiviation for the change. At first glance I think my preference would be a man-specific rather than a general groff utf-8 device solution.
