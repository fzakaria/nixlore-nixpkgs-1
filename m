From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] freerdp: drop freerdp 2.x, move to by-name
Date: Thu, 27 Mar 2025 10:28:27 +0000
Message-ID: <392754.c2757527246@nixpkgs.nixlore.dev>
In-Reply-To: <392754@nixpkgs.nixlore.dev>
References: <392754@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392754#issuecomment-2757527246
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok huh? I blundered - turns out `krdc` and `krdp` did use freerdp2?? i did grep through the repo, i really do wonder why i missed that.... Now this is awkward. Sorry, absolutely my fault! Looking into a fix (that ideally isn't just a revert here).
