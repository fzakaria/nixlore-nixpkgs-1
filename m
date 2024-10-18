From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos-rebuild: Fix broken `-I` option
Date: Fri, 18 Oct 2024 19:20:34 +0000
Message-ID: <348886.c2423094678@nixpkgs.nixlore.dev>
In-Reply-To: <348886@nixpkgs.nixlore.dev>
References: <348886@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348886#issuecomment-2423094678
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@andersk I *strongly* recommend against using nixpkgs master in the general case.

@danwdart As with any bad nixos upgrade, you can rollback your system. `nixos-rebuild --rollback switch`
