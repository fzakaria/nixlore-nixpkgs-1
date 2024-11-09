From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rpm: 4.18.1 -> 4.20.0
Date: Sat, 09 Nov 2024 10:15:00 +0000
Message-ID: <354695.c2466159485@nixpkgs.nixlore.dev>
In-Reply-To: <354695@nixpkgs.nixlore.dev>
References: <354695@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354695#issuecomment-2466159485
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream no longer does feature detection. Features that are not supported on a platform (or not wanted) have to be disabled manually instead of relying on the library/function not being present. Of course, the unconditional systemd stuff is also a problem for non-Linux.
