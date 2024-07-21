From: "coreyoconnor" <coreyoconnor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: All keyboard input blocked by `interception-tools` after a rebuild
Date: Sun, 21 Jul 2024 23:28:16 +0000
Message-ID: <263513.c2241812595@nixpkgs.nixlore.dev>
In-Reply-To: <263513@nixpkgs.nixlore.dev>
References: <263513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/263513#issuecomment-2241812595
X-GitHub-Login: coreyoconnor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I suspect this is a keyd issue. Restarting keyd restores input.  I'm not sure what to tie the service lifetime of keyd to in order to resolve this. dbus?
