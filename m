From: "huantianad" <huantianad@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bitwarden-desktop: fix system authentication
Date: Sun, 06 Oct 2024 05:09:36 +0000
Message-ID: <339384.c2395297066@nixpkgs.nixlore.dev>
In-Reply-To: <339384@nixpkgs.nixlore.dev>
References: <339384@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339384#issuecomment-2395297066
X-GitHub-Login: huantianad
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> (we could consider also copying the native messaging file to `$out/lib/mozilla/native-messaging-hosts` for the firefox module to work as well; this would likely just require 1 more awk command)

Maybe we could do this so this derivation is consistent with the others? 

Also this native messaging hosts is done on the derivation level and not on the module level. 

I'm also not sure if there is something that the Firefox maintainers would prefer, not sure if it's worth asking tho.

I think we can discuss this further in a separate issue/PR if more convenient and get this merged first.
