From: "LDprg" <LDprg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: dbus-broker fails to start
Date: Tue, 30 Apr 2024 11:58:36 +0000
Message-ID: <302771.c2085132657@nixpkgs.nixlore.dev>
In-Reply-To: <302771@nixpkgs.nixlore.dev>
References: <302771@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/302771#issuecomment-2085132657
X-GitHub-Login: LDprg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Unfortunately it's very inconvenient for me to break my Pi on purpose for debugging for reasons mentioned above and I've given all the information I can (I've followed the instructions in the logs and got nowhere). The issue is probably indeed to specific to my setup.
> 
> Also, I've noticed that `dbus-broker` was spamming the logs on my other systems with warnings as well, and I don't like upstream's attitude towards breaking user's systems, so I've gone back to `dbus` on all my systems in any case.

@SFrijters the warnings are probably related to #303078. Those can be safely ignored since the underlying issue (duplicate names) still persists on dbus. Dbus however doesn't log any duplicates and dbus-broker does. Dbus-broker is generally more verbose than dbus.
