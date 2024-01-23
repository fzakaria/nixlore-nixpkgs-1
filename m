From: "imincik" <imincik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pyproj: change data dir priorities
Date: Tue, 23 Jan 2024 12:29:30 +0000
Message-ID: <282139.c1905960081@nixpkgs.nixlore.dev>
In-Reply-To: <282139@nixpkgs.nixlore.dev>
References: <282139@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/282139#issuecomment-1905960081
X-GitHub-Login: imincik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What about setting multiple paths like this `PROJ_DATA=${proj}/share/proj:<PATH2>:<PATH3>` ? Can this solve your problem ?
