From: "msgilligan" <msgilligan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build OpenJDK with Clang (and for darwin)
Date: Thu, 17 Jul 2025 19:14:13 +0000
Message-ID: <313213.c3085178526@nixpkgs.nixlore.dev>
In-Reply-To: <313213@nixpkgs.nixlore.dev>
References: <313213@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/313213#issuecomment-3085178526
X-GitHub-Login: msgilligan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In a discussion in the NixOS JVM Matrix group, @emilazy suggested:

> you only need Xcode itself in rare cases like the metal command-line tool or ibtool

> it's not inconceivable that the WebKit build in OpenJFX wants metal or something but I'd be extremely surprised for OpenJDK

> I truly think it's probably as easy as turning off GTK/JavaFX, maybe turning off the X11 dependencies, maybe adjusting some of the prefixed tool stuff, and firing off a build
