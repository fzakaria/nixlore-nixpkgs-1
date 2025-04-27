From: "ShyAssassin" <ShyAssassin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] vrcx: Build from source
Date: Sun, 27 Apr 2025 06:33:13 +0000
Message-ID: <402174.c2833204566@nixpkgs.nixlore.dev>
In-Reply-To: <402174@nixpkgs.nixlore.dev>
References: <402174@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402174#issuecomment-2833204566
X-GitHub-Login: ShyAssassin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

LGTM, I just want to quickly test it on my machine first.
Also, when creating the desktop file, we should probably register the MIME type for VRCX's URL handler should be something like `MimeType=x-scheme-handler/vrcx`
