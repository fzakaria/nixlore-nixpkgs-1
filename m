From: "bcdarwin" <bcdarwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] psychopy: init at 2023.2.4
Date: Sun, 24 Dec 2023 19:02:19 +0000
Message-ID: <274862.c1868577222@nixpkgs.nixlore.dev>
In-Reply-To: <274862@nixpkgs.nixlore.dev>
References: <274862@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/274862#issuecomment-1868577222
X-GitHub-Login: bcdarwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> aaa, psychtoolbox has so many licenses, some of which are not in nixpkgs

In this case I would set `licenses = [ lib.licenses.unfree ];` (since some of them have non-commercial clauses).
