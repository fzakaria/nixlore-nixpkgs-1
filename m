From: "delroth" <delroth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sudo: 1.9.15p1 -> 1.9.15p2
Date: Fri, 10 Nov 2023 09:18:39 +0000
Message-ID: <266625.c1805363645@nixpkgs.nixlore.dev>
In-Reply-To: <266625@nixpkgs.nixlore.dev>
References: <266625@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266625#issuecomment-1805363645
X-GitHub-Login: delroth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FWIW we're not impacted by the only bug fixed in this p2 version (according to the changelog).

@ofborg build sudo nixosTests.sudo
