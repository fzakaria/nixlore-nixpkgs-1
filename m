From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] ocamlPackages.smtml: init at 0.7.0
Date: Fri, 13 Jun 2025 04:30:30 +0000
Message-ID: <414281.c2968994204@nixpkgs.nixlore.dev>
In-Reply-To: <414281@nixpkgs.nixlore.dev>
References: <414281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414281#issuecomment-2968994204
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No, they don’t “need” to. For instance, the first commit in your other PR, that adds `hc` looks ready and could be merged. But now it is stuck by the other commits that need polishing or discussion. The problem is that any review of that PR will need to look again (and again) at this commit (e.g. just to be sure it did not get broken by accident during a rebase), creating unnecessary work.
