From: "xyproto" <xyproto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] tinyxxd: init at 1.3.5, use as default xxd
Date: Fri, 23 Aug 2024 11:05:51 +0000
Message-ID: <335277.c2306856400@nixpkgs.nixlore.dev>
In-Reply-To: <335277@nixpkgs.nixlore.dev>
References: <335277@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335277#issuecomment-2306856400
X-GitHub-Login: xyproto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I added `tinyxxd.1` (man page), `AUTHORS.md` (list of all previous and current contributors to xxd + tinyxxd), clarified that the license is currently only GPL2 (but a dual X11-MIT / GPL2 license might be possible in the future), clarified symlinking/replacing xxd in the `README.md`.

I also made a [new release](https://github.com/xyproto/tinyxxd/releases/tag/v1.3.4) of tinyxxd, that includes the new files.
