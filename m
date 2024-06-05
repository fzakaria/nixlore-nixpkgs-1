From: "afh" <afh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Refactor texinfo and update 7.0.3 -> 7.1
Date: Wed, 05 Jun 2024 17:57:33 +0000
Message-ID: <289690.c2150638396@nixpkgs.nixlore.dev>
In-Reply-To: <289690@nixpkgs.nixlore.dev>
References: <289690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289690#issuecomment-2150638396
X-GitHub-Login: afh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@oxij I went ahead and re-worked this PR to include the feedback you gave. Hopefully I addressed all your previous comments, if there is anything that I omitted, please let me know.

Regarding use of `nixfmt` I created a separate commit for that, so it can easily be excluded from this PR.
Should you and other folks reviewing this PR be in favor of the reformatting I'd happily squash the refactor and reformatting commits.
