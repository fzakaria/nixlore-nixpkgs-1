From: "walseb" <walseb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Firefox NixExtensions no longer works after upgrading to 23.11
Date: Fri, 15 Dec 2023 20:03:17 +0000
Message-ID: <273509.c1858424378@nixpkgs.nixlore.dev>
In-Reply-To: <273509@nixpkgs.nixlore.dev>
References: <273509@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/273509#issuecomment-1858424378
X-GitHub-Login: walseb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi! I'm having the same issue but with `firefox-unwrapped`.

Where would I set `browser.requireSigning` and `browser.pipewireSupport` in my config? I tried feeding them as arguments to the wrapper as well as overriding them in `firefox-unwrapped`, but none of them worked.

Thanks for any help!
