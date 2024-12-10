From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Settings button doesn't work in GSConnect extension interface (GNOME Extensions App)
Date: Tue, 10 Dec 2024 13:17:39 +0000
Message-ID: <363724.c2531612199@nixpkgs.nixlore.dev>
In-Reply-To: <363724@nixpkgs.nixlore.dev>
References: <363724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/363724#issuecomment-2531612199
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fix is available in:

- https://github.com/NixOS/nixpkgs/pull/363911 .

I wonder if `substituteInPlace --subst-var-by` should fail if the substitution does nothing, like `--replace-fail`.
