From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] stdenvAdapters.overrideSDK: propagate SDK override to bintools.
Date: Tue, 14 Nov 2023 15:05:20 +0000
Message-ID: <265139.c1810410494@nixpkgs.nixlore.dev>
In-Reply-To: <265139@nixpkgs.nixlore.dev>
References: <265139@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265139#issuecomment-1810410494
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> No changes whatsoever. No need to look into mupdf though, I can test with any other app.

That sounds like an issue with mupdf on staging then. I opened #267467 for the xcbuild change.

I’m going to set this to draft until I get a chance to look into why it’s not passing the right flags to the linker.
