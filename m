From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] setup-hooks: add fix-darwin-duplicate-lc-rpaths
Date: Mon, 14 Apr 2025 13:25:30 +0000
Message-ID: <398156.c2801708663@nixpkgs.nixlore.dev>
In-Reply-To: <398156@nixpkgs.nixlore.dev>
References: <398156@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398156#issuecomment-2801708663
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This seems like a fine interim solution. The “proper” fix is to backport the filtering done by ld-prime to ld64.

I can do that, but it will take some time (meaning very unlikely for 25.05). Can someone with access to the Xcode toolchain post the warning it prints? I’d like to make sure I make the messages match just in case something actually cares about that.
