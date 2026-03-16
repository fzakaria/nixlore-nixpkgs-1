From: "sylr" <sylr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] trufflehog: wrapProgram to ignore updater
Date: Mon, 16 Mar 2026 10:46:34 +0000
Message-ID: <365996.c4066760751@nixpkgs.nixlore.dev>
In-Reply-To: <365996@nixpkgs.nixlore.dev>
References: <365996@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365996#issuecomment-4066760751
X-GitHub-Login: sylr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@sarcasticadmin @fabaff I second @beeb, this also break my CI scripts that are sometimes ran without nix and where I already use the `--no-update` flag.

IMHO this wrapper makes no sense and the --no-update should be used where it actually solves a problem.
