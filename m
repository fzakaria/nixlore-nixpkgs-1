From: "afh" <afh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tinycc: fix build on x86_64-darwin
Date: Fri, 07 Jun 2024 10:04:43 +0000
Message-ID: <315922.c2154518035@nixpkgs.nixlore.dev>
In-Reply-To: <315922@nixpkgs.nixlore.dev>
References: <315922@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315922#issuecomment-2154518035
X-GitHub-Login: afh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There is a change tinycc will support arm; although the message is from April 2022:
> We are probably not too far from true aarch64 support as it detects two
reloc issues (as far I understand) but I've no idea on how to implement
them, esp because I unable to find info on those reloc types anywhere.

— https://www.mail-archive.com/tinycc-devel@nongnu.org/msg10200.html
