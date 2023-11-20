From: "GetPsyched" <GetPsyched@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python311Packages.deap: fix build
Date: Mon, 20 Nov 2023 06:23:28 +0000
Message-ID: <268633.c1818297813@nixpkgs.nixlore.dev>
In-Reply-To: <268633@nixpkgs.nixlore.dev>
References: <268633@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268633#issuecomment-1818297813
X-GitHub-Login: GetPsyched
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ofborg shouldn't add the `by: package maintainer` label as it's misleading in this case. I added myself as the maintainer in this PR but I'm pretty sure that tag is for existing maintainers pushing updates, not me.

Also, consider removing @PsyanticY from maintainers as they've not been active on GitHub for over a year judging from their contribution list?
