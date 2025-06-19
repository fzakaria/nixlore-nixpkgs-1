From: "Zentheon" <Zentheon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: UKMM: failed to create directory (permission denied)
Date: Thu, 19 Jun 2025 02:15:35 +0000
Message-ID: <418002.c2986364137@nixpkgs.nixlore.dev>
In-Reply-To: <418002@nixpkgs.nixlore.dev>
References: <418002@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/418002#issuecomment-2986364137
X-GitHub-Login: Zentheon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No clue. creating that fake home directory and setting permissions seems to work, so I guess I'll just work with that. Either way it's not an issue with the package itself

edit: turns out ukmm uses a config folder under ~/.config, and I just so happened to have a quite old one lingering there, which then pointed to a storage location it couldn't write to.
