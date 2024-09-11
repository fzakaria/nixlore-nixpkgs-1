From: "konst-aa" <konst-aa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] akkuPackages.machine-code: remove all-a64.sps test
Date: Wed, 11 Sep 2024 17:20:17 +0000
Message-ID: <341198.c2344262096@nixpkgs.nixlore.dev>
In-Reply-To: <341198@nixpkgs.nixlore.dev>
References: <341198@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341198#issuecomment-2344262096
X-GitHub-Login: konst-aa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Can you place the comment outside of the text? Then it does not cause a rebuild if we ever decide to change the comment.

Oh shoot, I didn't think of this when writing overrides. Should I update them in the next PR that changes akkuDerivation?
