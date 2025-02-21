From: "pitkling" <pitkling@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/26] py7zr: init at 0.22.0
Date: Fri, 21 Feb 2025 15:23:28 +0000
Message-ID: <365111.c2674842879@nixpkgs.nixlore.dev>
In-Reply-To: <365111@nixpkgs.nixlore.dev>
References: <365111@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365111#issuecomment-2674842879
X-GitHub-Login: pitkling
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@poperigby: I stumbled upon your PR since I require `py7zr` and `pyzstd` for a project. Then I also saw [your comment](https://github.com/NixOS/nixpkgs/pull/381975#issuecomment-2660318263) in another PR that already merged `pyzstd` where you mentioned you won't get to cleaning up the commit history for a while (which seems to be [the only thing blocking this](https://github.com/NixOS/nixpkgs/pull/365111#pullrequestreview-2585633814), right @MattSturgeon?).

Since I rebased your PR for my project anyway onto master and cleaned it up a bit, I could just start a PR with my local branch of your PR (one commit per new python package, properly attributed to you and @ByteSudoer; no additional changes compared to your PR), if you don't mind me taking over.
