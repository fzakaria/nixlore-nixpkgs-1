From: "dscottboggs" <dscottboggs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] freetube: use current Electron
Date: Sun, 29 Oct 2023 12:11:18 +0000
Message-ID: <264134.c1784087014@nixpkgs.nixlore.dev>
In-Reply-To: <264134@nixpkgs.nixlore.dev>
References: <264134@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264134#issuecomment-1784087014
X-GitHub-Login: dscottboggs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That was what I originally was trying to do. Not sure if the `-bin` is a problem.

Also that means that since 27 is not in 23.05 that this will not be able to be backported.

Since the bug seems to have to do with Wayland I feel that I should note that I only tested it (so far) on X11
