From: "malmeloo" <malmeloo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] deskthing: init at 0.11.17
Date: Mon, 23 Jun 2025 21:36:50 +0000
Message-ID: <406532.c2998017194@nixpkgs.nixlore.dev>
In-Reply-To: <406532@nixpkgs.nixlore.dev>
References: <406532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406532#issuecomment-2998017194
X-GitHub-Login: malmeloo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Updated to v0.11.10 and fixed the desktop icon which was apparently broken.

If you had a lower version installed before you might want to wipe your config: `rm -rf ~/.config/deskthing`. Deskthing does not appear to handle config migrations well.

Also new in this version: if no apps are shown under the "Downloads" menu or you get other weird errors, you might need to use the "Refresh" button on the left a few times. It's... not the most stable program.
