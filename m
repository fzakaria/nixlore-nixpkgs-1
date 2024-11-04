From: "paparodeo" <paparodeo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] llvmPackages_19: 19.1.1 -> 19.1.3
Date: Mon, 04 Nov 2024 19:57:37 +0000
Message-ID: <352781.c2455585799@nixpkgs.nixlore.dev>
In-Reply-To: <352781@nixpkgs.nixlore.dev>
References: <352781@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352781#issuecomment-2455585799
X-GitHub-Login: paparodeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Oh, I was kinda wanting to do this after 24.11 heh. Are the fixes important enough for 24.11?

why? there were some erroneous symbols left in libc++ for 19.1.0 that were removed in 19.1.2. the change log lists various other bug fixes. seems perfectly acceptable to go in 24.11.
