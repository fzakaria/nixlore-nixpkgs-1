From: "d-brasher" <d-brasher@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] material-maker: init at 1.3
Date: Sun, 04 Aug 2024 08:32:28 +0000
Message-ID: <331491.c2267430315@nixpkgs.nixlore.dev>
In-Reply-To: <331491@nixpkgs.nixlore.dev>
References: <331491@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331491#issuecomment-2267430315
X-GitHub-Login: d-brasher
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It now appears to miss a `nixfmt` pass (probably a trailing whitespace somewhere)

(if it can be of help, to squash commits I usually use `git rebase --interactive [latest commit on master]` and select all the commits to squash, this would prevent any merge conflict)
