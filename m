From: "tomodachi94" <tomodachi94@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Tracking: Remove old / unused JDK derivations
Date: Sat, 02 Aug 2025 06:44:44 +0000
Message-ID: <313208.c3146272345@nixpkgs.nixlore.dev>
In-Reply-To: <313208@nixpkgs.nixlore.dev>
References: <313208@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/313208#issuecomment-3146272345
X-GitHub-Login: tomodachi94
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm trying to open a Java Web Start file [...]

Have you tried `adoptopenjdk-icedtea-web`? It appears to let you do this. I think you'll need to also pull in `openjfx` if your JWS file uses that.
