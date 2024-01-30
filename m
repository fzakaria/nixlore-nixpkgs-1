From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] mpv: 0.36.0 -> 0.37.0
Date: Tue, 30 Jan 2024 14:35:00 +0000
Message-ID: <270691.c1917014744@nixpkgs.nixlore.dev>
In-Reply-To: <270691@nixpkgs.nixlore.dev>
References: <270691@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270691#issuecomment-1917014744
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The python script tries to sign by itself now, but `sigtool` doesn't have `--deep`.

You may want to upstream the changes for this. `--deep` is deprecated in `codesign` as of macOS 13.
