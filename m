From: "chewblacka" <chewblacka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bazecor: 1.3.8 -> 1.3.9, install `.desktop` entry and icon
Date: Mon, 08 Jan 2024 19:11:23 +0000
Message-ID: <279652.r1809837595@nixpkgs.nixlore.dev>
In-Reply-To: <279652@nixpkgs.nixlore.dev>
References: <279652@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279652#pullrequestreview-1809837595
X-GitHub-Login: chewblacka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Might as well install the icon as well: 

    install -m 444 -D ${src}/bazecor.png -t $out/share/pixmaps
