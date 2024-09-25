From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: mpv
Date: Wed, 25 Sep 2024 22:57:23 +0000
Message-ID: <340574.c2375415087@nixpkgs.nixlore.dev>
In-Reply-To: <340574@nixpkgs.nixlore.dev>
References: <340574@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/340574#issuecomment-2375415087
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This error is because mpv now detects which protocols are supported and renders the desktop file accordingly. Note that the reporter uses a git snapshot of mpv. This is thus unsupported and has to be fixed in the overlay. It will be fixed with the next version upgrade to 0.39.0: #344452.
