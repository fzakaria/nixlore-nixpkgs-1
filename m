From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: PR-based workflow for periodic merges
Date: Sat, 12 Jul 2025 08:01:55 +0000
Message-ID: <424345.c3064915147@nixpkgs.nixlore.dev>
In-Reply-To: <424345@nixpkgs.nixlore.dev>
References: <424345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/424345#issuecomment-3064915147
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

One open question for me: *How* is the PR actually merged?

We most likely can't do a fast-forward merge there, because staging-next or staging might have been merged into in the meantime. We can either do a rebase merge in this case or do another merge commit. Would be we OK with the latter? This basically means two merge commits per level, not one.
