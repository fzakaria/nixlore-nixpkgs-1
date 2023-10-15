From: "lucasew" <lucasew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Krita 5.2.0
Date: Sun, 15 Oct 2023 03:21:51 +0000
Message-ID: <261146.c1763253970@nixpkgs.nixlore.dev>
In-Reply-To: <261146@nixpkgs.nixlore.dev>
References: <261146@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261146#issuecomment-1763253970
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Split it up in three commits:
- lager: init at 0.1.0
- zug: init at 0.1.0
- krita: 5.15 -> 5.20

To split up stuff in all-packages use `git add --interactive` though I recommend using `pkgs/by-name` at least for new packages if possible.
