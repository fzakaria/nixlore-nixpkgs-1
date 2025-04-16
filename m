From: "marcin-serwin" <marcin-serwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] signal-desktop-source: rename to signal-desktop
Date: Wed, 16 Apr 2025 15:11:06 +0000
Message-ID: <399198.r2772906156@nixpkgs.nixlore.dev>
In-Reply-To: <399198@nixpkgs.nixlore.dev>
References: <399198@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399198#pullrequestreview-2772906156
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update script of `signal-desktop-bin`  also needs to be updated due to rename.

This is a breaking change for darwin users that still reference `signal-desktop` since it will not build for them, are we okay with that?
