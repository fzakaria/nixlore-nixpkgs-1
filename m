From: "Moredread" <Moredread@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openttd: add OpenGL, OpusFile and LZO as dependencies
Date: Sat, 31 May 2025 23:12:17 +0000
Message-ID: <412757.c2925927960@nixpkgs.nixlore.dev>
In-Reply-To: <412757@nixpkgs.nixlore.dev>
References: <412757@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412757#issuecomment-2925927960
X-GitHub-Login: Moredread
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@fpletz @jcumming OpenTTD supports building with allegro as an alternative graphics backend. Do you think it would be worthwhile to add that as an option? Allegro adds about 300-400 MB as  (recursive) runtime dependencies.

Also OpenTTD can be built without graphics support as a dedicated server. The same question arises there, should we add a openttd-dedicated package?
