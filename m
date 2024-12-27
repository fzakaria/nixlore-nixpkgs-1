From: "srounce" <srounce@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] super-slicer: fix STEP importer library not found
Date: Fri, 27 Dec 2024 09:41:36 +0000
Message-ID: <366654.c2563514395@nixpkgs.nixlore.dev>
In-Reply-To: <366654@nixpkgs.nixlore.dev>
References: <366654@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366654#issuecomment-2563514395
X-GitHub-Login: srounce
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After a bit more looking around it seems the compilation error was fixed in this revision:
https://github.com/supermerill/SuperSlicer/commit/75d4bee84740a8dcc9e4e2113795fd67107d03d1
