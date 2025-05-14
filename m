From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tauon: 7.9.0 -> 8.0.1
Date: Wed, 14 May 2025 17:31:28 +0000
Message-ID: <405753.c2881013969@nixpkgs.nixlore.dev>
In-Reply-To: <405753@nixpkgs.nixlore.dev>
References: <405753@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405753#issuecomment-2881013969
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On further inspection this seems to be a sdl3_ttf issue not pysdl3 issue, and i'm unable to recreate it on the darwin community builder indicating that the harfbuzz package is not guaranteed to be present on a given darwin machine
