From: "vinnymeller" <vinnymeller@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bite: init at 0.2.1
Date: Thu, 18 Apr 2024 22:16:45 +0000
Message-ID: <304829.c2065419069@nixpkgs.nixlore.dev>
In-Reply-To: <304829@nixpkgs.nixlore.dev>
References: <304829@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/304829#issuecomment-2065419069
X-GitHub-Login: vinnymeller
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Aleksanaa  thank you for your help so far. It should work on wayland now. I made wayland vm to test there from now on.

I'm just trying to understand your other requests so I can do it right next time.

- `pixmaps` only appears in all of nixpkgs ~300 times. how do I know when I need to add files here / when would I not need to?
- from looking at other derivations it seems that some build processes produce `desktop` files. when that happens, in the derivation we move desktop file to `$out/share/applications`. some builds (this pr) doesn't, so we do it. yes?  -- should basically all gui apps have a desktop file?

https://specifications.freedesktop.org/ <- should I generally refer to these specs where applicable?
