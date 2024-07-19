From: "kennystrawnmusic" <kennystrawnmusic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Remove ftpmirror.gnu.org from list of GNU mirrors
Date: Fri, 19 Jul 2024 15:16:03 +0000
Message-ID: <328452.r2188490971@nixpkgs.nixlore.dev>
In-Reply-To: <328452@nixpkgs.nixlore.dev>
References: <328452@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328452#pullrequestreview-2188490971
X-GitHub-Login: kennystrawnmusic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Left it commented out as opposed to completely removing so that, in the event that ftpmirror.gnu.org is no longer down, this can be reverted simply by uncommenting.
