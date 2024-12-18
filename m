From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: xpadneo
Date: Wed, 18 Dec 2024 16:11:29 +0000
Message-ID: <366090.c2551732213@nixpkgs.nixlore.dev>
In-Reply-To: <366090@nixpkgs.nixlore.dev>
References: <366090@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/366090#issuecomment-2551732213
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You can pass "Wno-error=incompatible-pointer-types" in CFLAGS to fix the build. Though I am a bit confused as to why the error occurs, that warning only became an error in GCC 14.
