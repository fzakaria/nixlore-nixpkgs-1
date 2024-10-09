From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] shadps4: init at 0.3.0-unstable-2024-10-13
Date: Wed, 09 Oct 2024 07:27:40 +0000
Message-ID: <340215.c2401544874@nixpkgs.nixlore.dev>
In-Reply-To: <340215@nixpkgs.nixlore.dev>
References: <340215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340215#issuecomment-2401544874
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The emulator crashed when clicking play, but it may not be due to the PR since the appimage also crashes. The errors show that the emulator doesn't support certain thread settings, has some missing functions, and can't fully access the game files. https://github.com/shadps4-emu/shadPS4/issues/1311
