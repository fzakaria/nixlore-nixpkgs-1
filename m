From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] floorp: 11.6.1 -> 11.7.1
Date: Sat, 23 Dec 2023 23:06:34 +0000
Message-ID: <275386.c1868386009@nixpkgs.nixlore.dev>
In-Reply-To: <275386@nixpkgs.nixlore.dev>
References: <275386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275386#issuecomment-1868386009
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport to `release-23.11` failes because #270455 (11.6.0 -> 11.6.1) is missing in `release-23.11`.
Meaning `release-23.11` is still on `11.6.0`.
