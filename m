From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] the-dark-mod: init at 2.12
Date: Mon, 02 Dec 2024 13:55:00 +0000
Message-ID: <356578.c2511609884@nixpkgs.nixlore.dev>
In-Reply-To: <356578@nixpkgs.nixlore.dev>
References: <356578@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356578#issuecomment-2511609884
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Note to committers: this PR would likely have to depend on a PR I'll make that unifies the pattern of "program wants writable working directory that also contains all the assets" pattern that I've seen in at least three games I've packaged now. It's simply too common and annoying to deal with to justify having a bespoke solution for each package...
