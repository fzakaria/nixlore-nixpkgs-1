From: "maralorn" <maralorn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] haskellPackages.quickspec: Unmark broken
Date: Sun, 18 Aug 2024 20:23:17 +0000
Message-ID: <335548.c2295379658@nixpkgs.nixlore.dev>
In-Reply-To: <335548@nixpkgs.nixlore.dev>
References: <335548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335548#issuecomment-2295379658
X-GitHub-Login: maralorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That's one of those overrides which we regularly forget to remove. Maybe we can add an assert on the package version with a comment which tells us to remove the override?
