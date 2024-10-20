From: "anthr76" <anthr76@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: shadps4 `Cannot mix incompatible Qt library (6.7.2) with this library (6.8.0)`
Date: Sun, 20 Oct 2024 00:15:20 +0000
Message-ID: <349618.c2424315365@nixpkgs.nixlore.dev>
In-Reply-To: <349618@nixpkgs.nixlore.dev>
References: <349618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/349618#issuecomment-2424315365
X-GitHub-Login: anthr76
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I would assume it's likely missing a wrapper to ensure QT is not using shared libraries from the system. I'm going to update my system to https://github.com/NixOS/nixpkgs/tree/4c2fcb090b1f3e5b47eaa7bd33913b574a11e0a0
