From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.ormsgpack: init at 1.9.1
Date: Tue, 01 Apr 2025 22:11:52 +0000
Message-ID: <395287.c2770803270@nixpkgs.nixlore.dev>
In-Reply-To: <395287@nixpkgs.nixlore.dev>
References: <395287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395287#issuecomment-2770803270
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Sigmanificient got it. `python3Packages.pyinstaller` is a packaging tool; what you saw was the "pyinstaller install hook". It's supposed to be there.
