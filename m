From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] firedragon: init at 11.20.0-1
Date: Mon, 02 Dec 2024 02:40:28 +0000
Message-ID: <332242.c2510445707@nixpkgs.nixlore.dev>
In-Reply-To: <332242@nixpkgs.nixlore.dev>
References: <332242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332242#issuecomment-2510445707
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've checked that `firedragon-unwrapped.outPath` remains the same (after removing the patches) whether putting inside or outside of `by-name`. Your build error can only be caused by something else, e.g. you rebased to latest master, race condition in build scripts, etc
