From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: firefox wrapper: ability to customise autoconfig.js
Date: Fri, 11 Apr 2025 10:30:18 +0000
Message-ID: <299595.c2796518739@nixpkgs.nixlore.dev>
In-Reply-To: <299595@nixpkgs.nixlore.dev>
References: <299595@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/299595#issuecomment-2796518739
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`firefox.policies.Preferences` is less flexible than `firefox.autoConfig` (which instead modifies `lib/firefox/mozilla.cfg`), i'd rather use the latter (it additionally allows set parameters in such way, that they aren't locked and can be changed by a user, but reset on restart)
