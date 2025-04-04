From: "c2main" <c2main@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: parser bug ? Unexpected error from `flake.nix`
Date: Fri, 04 Apr 2025 06:45:46 +0000
Message-ID: <395935.c2777695666@nixpkgs.nixlore.dev>
In-Reply-To: <395935@nixpkgs.nixlore.dev>
References: <395935@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/395935#issuecomment-2777695666
X-GitHub-Login: c2main
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It was wrong repo and not a bug (in nix), though I comment here in case it can be useful for others: newbie issue.

My issue was in the flake of the input in its new branch, not in the flake I was editing. I keep a note to always check in the store what file nix is evaluating, really.
