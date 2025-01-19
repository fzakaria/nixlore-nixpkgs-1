From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] code-cursor: add Darwin support, bump to 0.45.8
Date: Sun, 19 Jan 2025 19:28:16 +0000
Message-ID: <374944.c2600990811@nixpkgs.nixlore.dev>
In-Reply-To: <374944@nixpkgs.nixlore.dev>
References: <374944@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374944#issuecomment-2600990811
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Switching to draft for a moment while I figure out why launching via the command line isn't working. (It was working last night, so I'm puzzled)

Edit: Reverting to the code before the `ln -s` as that worked. I'd patch the `code` launcher script, but the darn thing is signed. I may experiment with making a copy of the script into `$out/bin` and patching it later, but it's not enough to stop the PR.
