From: "claes" <claes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flatpak: use $TZDIR for zoneinfo
Date: Sun, 22 Sep 2024 09:07:29 +0000
Message-ID: <343590.c2366230383@nixpkgs.nixlore.dev>
In-Reply-To: <343590@nixpkgs.nixlore.dev>
References: <343590@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343590#issuecomment-2366230383
X-GitHub-Login: claes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have doubts the original fix in Flatpak actually resolves the problem. See my comment in https://github.com/NixOS/nixpkgs/issues/238386
I tried to verify this and could not confirm the fix actually working
