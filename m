From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xwax: fix the build (missing alsa-lib input)
Date: Sat, 10 May 2025 11:59:36 +0000
Message-ID: <402378.c2868779111@nixpkgs.nixlore.dev>
In-Reply-To: <402378@nixpkgs.nixlore.dev>
References: <402378@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402378#issuecomment-2868779111
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Currently the derivation does not install them. Should it? I was not sure if the users are expected to provide their own equivalent importers.
