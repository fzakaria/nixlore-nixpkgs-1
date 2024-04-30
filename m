From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: dbus-broker fails to start
Date: Tue, 30 Apr 2024 08:12:15 +0000
Message-ID: <302771.c2084669614@nixpkgs.nixlore.dev>
In-Reply-To: <302771@nixpkgs.nixlore.dev>
References: <302771@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/302771#issuecomment-2084669614
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unfortunately it's very inconvenient for me to break my Pi on purpose for debugging for reasons mentioned above and I've given all the information I can (I've followed the instructions in the logs and got nowhere). The issue is probably indeed to specific to my setup.

Also, I've noticed that `dbus-broker` was spamming the logs on my other systems with warnings as well, and I don't like upstream's attitude towards breaking user's systems, so I've gone back to `dbus` on all my systems in any case.
