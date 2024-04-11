From: "LDprg" <LDprg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: dbus broker errors "ignoring duplicate name"
Date: Thu, 11 Apr 2024 11:07:29 +0000
Message-ID: <303078.c2049445425@nixpkgs.nixlore.dev>
In-Reply-To: <303078@nixpkgs.nixlore.dev>
References: <303078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/303078#issuecomment-2049445425
X-GitHub-Login: LDprg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@K900 can you take a look at this seems like an error with kde 6 packages. Likely some old kde 5 packages get included along with the kde 6 ones.

@kreutzi The freedesktop ones are very likely just stuff like multiple file explorers that are installed on the system.
