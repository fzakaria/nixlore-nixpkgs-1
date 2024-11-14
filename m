From: "autra" <autra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Recent QGIS can only be run as root on non-NixOS
Date: Thu, 14 Nov 2024 22:33:43 +0000
Message-ID: <356000.c2477539942@nixpkgs.nixlore.dev>
In-Reply-To: <356000@nixpkgs.nixlore.dev>
References: <356000@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/356000#issuecomment-2477539942
X-GitHub-Login: autra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@schmidtnz can you do `export QT_XCB_GL_INTEGRATION=none` then try again without sudo? That's how I launched it when I was still on ubuntu. I didn't pin this as a bug then, but indeed, this should not be necessary.
