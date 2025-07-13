From: "iamanaws" <iamanaws@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] deezer-enhanced: init at 1.3.0
Date: Sun, 13 Jul 2025 01:06:48 +0000
Message-ID: <424686.c3066312623@nixpkgs.nixlore.dev>
In-Reply-To: <424686@nixpkgs.nixlore.dev>
References: <424686@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424686#issuecomment-3066312623
X-GitHub-Login: iamanaws
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Great!

But you have some git chaos going on. We need all the package related commits into single `deezer-enhanced: init at 1.3.0`

You can just run this:
`git reset --soft 57e9b4e3c9bd3664816d0860caecaa0a980e769e~1 && git commit --amend --no-edit`


And need to update commit message and PR title to match version 1.3.0
