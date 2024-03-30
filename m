From: "b-rodrigues" <b-rodrigues@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rPackages.exifr: set tool paths
Date: Sat, 30 Mar 2024 10:08:16 +0000
Message-ID: <300101.c2028000908@nixpkgs.nixlore.dev>
In-Reply-To: <300101@nixpkgs.nixlore.dev>
References: <300101@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300101#issuecomment-2028000908
X-GitHub-Login: b-rodrigues
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Build and example from Readme working, only perl complains it cannot set the locale so it fallbacks to c.utf8 but I guess this cannot really be avoided/up to the user.

LGTM
