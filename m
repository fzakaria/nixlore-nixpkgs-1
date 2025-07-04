From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: libsForQt5.discover
Date: Fri, 04 Jul 2025 14:35:10 +0000
Message-ID: <359592.c3036529527@nixpkgs.nixlore.dev>
In-Reply-To: <359592@nixpkgs.nixlore.dev>
References: <359592@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/359592#issuecomment-3036529527
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

qt5 is eol, and a qt6 version (which works) exists. A bare `discover` will now also throw, telling users to move to qt6 explicitly.
