From: "afh" <afh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] botan2: 2.19.3 -> 2.19.4
Date: Mon, 08 Apr 2024 17:35:14 +0000
Message-ID: <302530.c2043303530@nixpkgs.nixlore.dev>
In-Reply-To: <302530@nixpkgs.nixlore.dev>
References: <302530@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/302530#issuecomment-2043303530
X-GitHub-Login: afh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for chiming in @lheckemann, maybe you could share details about your test setup?

I've fetched this PR branch using `git fetch origin pull/302530/head:pr/302530` and switch to the branch using `git switch pr/302530` and then build monotone using `nix build -L .#monotone` with which I reliably run into the manpage install error.
