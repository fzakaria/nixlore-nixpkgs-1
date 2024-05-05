From: "colemickens" <colemickens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: python3.11-dbus-python-1.3.2-aarch64-unknown-linux
Date: Sun, 05 May 2024 22:33:13 +0000
Message-ID: <309395.c2094975761@nixpkgs.nixlore.dev>
In-Reply-To: <309395@nixpkgs.nixlore.dev>
References: <309395@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/309395#issuecomment-2094975761
X-GitHub-Login: colemickens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adding `dbus` to `nativeBuildInputs` "fixes" the build, but I'm not sure if that's totally valid.
