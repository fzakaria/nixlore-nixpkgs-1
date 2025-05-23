From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] maintainers/team-list: cosmic-utils: init
Date: Fri, 23 May 2025 19:54:48 +0000
Message-ID: <410283.r2865563838@nixpkgs.nixlore.dev>
In-Reply-To: <410283@nixpkgs.nixlore.dev>
References: <410283@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410283#pullrequestreview-2865563838
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

I don't want to be a spoilsport, but creating a team just to maintain a few packages is a waste. The point of a team is to maintain a relatively large ecosystem on Nixpkgs like a DE (GNOME, KDE), or compiler toolchain (stdenv, llvm).

NixOS/cosmic team was created to maintain and coordinate cosmic packages, modules and integration in Nixpkgs. Even if they don't take ownership of cosmic-utils packages and there are just a few more cosmic-utils packages in Nixpkgs, that alone doesn't warrant and justify a separate team. 

Commiters, feel free to unblock this by dismissing this review if you think otherwise.
