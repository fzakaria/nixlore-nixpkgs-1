From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] python312Packages.django-allauth: 65.7.0 -> 65.9.0
Date: Sun, 22 Jun 2025 15:55:08 +0000
Message-ID: <418357.c2994289656@nixpkgs.nixlore.dev>
In-Reply-To: <418357@nixpkgs.nixlore.dev>
References: <418357@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418357#issuecomment-2994289656
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I still might make sense to PR some of these changes. The netbox plugins have been broken when built outside of netbox for a while now. Would be good to get that sorted.

I bisected the pretix breakage to a fakeredis bump, so it did indeed not impact production use.
