From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] i3status-rust: make notmuch optional
Date: Wed, 05 Mar 2025 14:47:39 +0000
Message-ID: <387062.r2661358874@nixpkgs.nixlore.dev>
In-Reply-To: <387062@nixpkgs.nixlore.dev>
References: <387062@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387062#pullrequestreview-2661358874
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

The diff LGTM, though I would have preferred separate commits.  

~~**Note:** This PR **does not fix** `i3status-rust`; it only adds a flag to disable `notmuch`, which is the underlying issue preventing `i3status-rust` from building correctly.~~

~~While this is merely a workaround rather than a true fix, I’m okay with this change since the default flag value remains unchanged, meaning the real issue still needs to be addressed. That said, having the option to disable `notmuch` via a flag is a useful addition.~~

Edit: Fixed in https://github.com/NixOS/nixpkgs/issues/386681

Reviewed-by: drupol <drupol@users.noreply.github.com>
