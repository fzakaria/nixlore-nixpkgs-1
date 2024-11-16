From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] curl: backport netrc regression fix
Date: Sat, 16 Nov 2024 04:26:38 +0000
Message-ID: <356133.c2480392947@nixpkgs.nixlore.dev>
In-Reply-To: <356133@nixpkgs.nixlore.dev>
References: <356133@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356133#issuecomment-2480392947
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

CC @NixOS/nixos-release-managers, as curl 8.11 have already reached master and release-24.11.

I'd prefer we'd not ship a broken curl and git, so perhaps it's better to accept this huge rebuild and get it within this cycle before release.
