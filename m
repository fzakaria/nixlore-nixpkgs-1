From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] netdataCloud: enable cloud support for darwin.
Date: Fri, 27 Sep 2024 02:56:48 +0000
Message-ID: <342708.r2332661424@nixpkgs.nixlore.dev>
In-Reply-To: <342708@nixpkgs.nixlore.dev>
References: <342708@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342708#pullrequestreview-2332661424
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Drop the merge commit and instead rebase to keep the history clean.

Found the reason why it used to be disabled https://github.com/NixOS/nixpkgs/pull/123709#issuecomment-846107376 and as long as it builds its fixed
