From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: darwin.adv_cmds: ps always reports failure exit code
Date: Wed, 23 Sep 2026 17:19:43 +0000
Message-ID: <374909.c5799462514@nixpkgs.nixlore.dev>
In-Reply-To: <374909@nixpkgs.nixlore.dev>
References: <374909@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/374909#issuecomment-5799462514
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`uutils` is written in Rust. We don’t want Rust in the Darwin bootstrap if we can help it.

I can look at disabling entitlement enforcement to see if that resolves this issue, but finishing the Swift update is my focus at the moment. I’ll look into it after I open the Swift 6.4 PR.
