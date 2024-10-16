From: "sodiboo" <sodiboo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wootility: 4.6.21 -> 4.7.2
Date: Wed, 16 Oct 2024 09:47:51 +0000
Message-ID: <348989.c2416292498@nixpkgs.nixlore.dev>
In-Reply-To: <348989@nixpkgs.nixlore.dev>
References: <348989@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348989#issuecomment-2416292498
X-GitHub-Login: sodiboo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

wtf. what is upstream doing.
 [changelog](https://wooting.io/wootility/changelogs) say that 4.6.21 is latest, and 4.7.1 is *beta*.

but [the download link](https://api.wooting.io/public/wootility/download?os=linux&branch=lekker) redirects to an AppImage of 4.7.2

AUR already updated to that new version, which is why update scripts triggered in nixpkgs (repology now says 4.7.2 is latest) but uhh... maybe we should wait until changelogs come out?

the update isn't nonsense, but it feels sus. the vibes are bad. so maybe don't merge yet.

I also haven't tested this yet, so I cannot currently verify if the resulting package is actually functional (but there's no reason why it would be broken)
