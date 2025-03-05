From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Clearup and add examples when to squash commits
Date: Wed, 05 Mar 2025 12:59:16 +0000
Message-ID: <387164.c2700863807@nixpkgs.nixlore.dev>
In-Reply-To: <387164@nixpkgs.nixlore.dev>
References: <387164@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/387164#issuecomment-2700863807
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The original commits in https://github.com/NixOS/nixpkgs/pull/367229 make `git blame` meaningful because the reason for the change is associated via the message. Squashing them makes the history worse.

> Squashing commits is normal git practice.

Ensuring that the history is clean and useful is good Git practice. Squash merges are Git malpractice.
