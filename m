From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: libtesseract from Hydra is unsigned on Darwin
Date: Sun, 12 Nov 2023 16:56:12 +0000
Message-ID: <266778.c1807182524@nixpkgs.nixlore.dev>
In-Reply-To: <266778@nixpkgs.nixlore.dev>
References: <266778@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/266778#issuecomment-1807182524
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I found the issue 🎉

Unfortunately, it looks like this has caused libtesseract to not work on aarch64-darwin for... a very long time, possibly never.

PR incoming soon-ish.
