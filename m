From: "purcell" <purcell@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] youplot: init at 0.4.5
Date: Mon, 22 Jan 2024 17:07:18 +0000
Message-ID: <282952.c1904438637@nixpkgs.nixlore.dev>
In-Reply-To: <282952@nixpkgs.nixlore.dev>
References: <282952@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/282952#issuecomment-1904438637
X-GitHub-Login: purcell
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If I make the change here as requested by the failing check (i.e. move to `by-name/yo/youplot`) then the package isn't found by `nix run '.#youplot'`, whereas that command works using the current version of this PR. Can anyone advise?
