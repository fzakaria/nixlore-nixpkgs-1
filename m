From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Update fontconfig propagatedBuildInputs
Date: Mon, 13 May 2024 15:36:18 +0000
Message-ID: <311273.c2108034514@nixpkgs.nixlore.dev>
In-Reply-To: <311273@nixpkgs.nixlore.dev>
References: <311273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311273#issuecomment-2108034514
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh. CMake collects static flags from pkg-config (which include `Requires.private`) But those will not end up being used so you should be able to safely ignore that. See also https://github.com/NixOS/nixpkgs/issues/284596#issuecomment-1913696427
