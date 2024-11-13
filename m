From: "paparodeo" <paparodeo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.python-mapnik: mark broken
Date: Wed, 13 Nov 2024 18:59:55 +0000
Message-ID: <355713.c2474483284@nixpkgs.nixlore.dev>
In-Reply-To: <355713@nixpkgs.nixlore.dev>
References: <355713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355713#issuecomment-2474483284
X-GitHub-Login: paparodeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

marking it broken makes more sense to me. it seems like it needs to be somewhat in sync with mapnik. I tried to just update it but it failed to compile and all the things seemed to be at synced versions.

anyway, I also don't care about the package but think that marking broken is preferable to marking a possibly broken package as working.
