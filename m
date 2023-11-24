From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GNOME's Search Result for Settings app is broken
Date: Fri, 24 Nov 2023 20:40:58 +0000
Message-ID: <261679.c1826072217@nixpkgs.nixlore.dev>
In-Reply-To: <261679@nixpkgs.nixlore.dev>
References: <261679@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/261679#issuecomment-1826072217
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The trace above looks like the mouse thing issue fixed by https://github.com/NixOS/nixpkgs/pull/262568. I think the crashes when trying other panels must have been just from the mouse panel before it could be switched to the new one. g-c-c will now reset the panel when it detects it crashed previously so that should not happen either.
