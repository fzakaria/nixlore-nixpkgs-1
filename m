From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] uwsm: prefer user env binaries at runtime
Date: Mon, 25 Nov 2024 18:30:07 +0000
Message-ID: <358883.c2498753014@nixpkgs.nixlore.dev>
In-Reply-To: <358883@nixpkgs.nixlore.dev>
References: <358883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358883#issuecomment-2498753014
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> If UWSM has runtime executable dependencies, their paths should be passed explicitly at configure time

We already pass python interpreter bin using a meson flag. So wrapping with python at postInstall isn't needed anymore, but the rest still needs to be passed. 

I wonder how to make buildInputs here just work, like other packages.
