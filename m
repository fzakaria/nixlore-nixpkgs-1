From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [24.05] gitea: mark as insecure
Date: Sat, 12 Oct 2024 08:02:40 +0000
Message-ID: <347957.c2408448916@nixpkgs.nixlore.dev>
In-Reply-To: <347957@nixpkgs.nixlore.dev>
References: <347957@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347957#issuecomment-2408448916
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So, I've been told by @emilylange about the situation at forgejo (thanks a lot for that btw!) which is

* there's no security release for that
* no hotfix at codeberg.org

i.e. the severity is considered rather low and probably nothing to mark the entire package as insecure over that.

I'm inclined to agree. This would probably be something that can be handled by a warning if rfc127 infrastructure was already in place.

I'll give @NixOS/security a few hours to object, then close.
