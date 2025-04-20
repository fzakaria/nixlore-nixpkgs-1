From: "rhendric" <rhendric@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] makeBinaryWrapper: --add-flags arguments now properly escaped
Date: Sun, 20 Apr 2025 19:55:37 +0000
Message-ID: <397604.r2780320299@nixpkgs.nixlore.dev>
In-Reply-To: <397604@nixpkgs.nixlore.dev>
References: <397604@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397604#pullrequestreview-2780320299
X-GitHub-Login: rhendric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

> despite being a completely functional tokenizer in bash in ~100 lines

Not despite, *because*. We should not be maintaining a ~100-line Bash tokenizer hidden away in this wrapper script builder for a use case this misguided. Every working software developer learns that a line of code is a debt, not an asset.

Sorry kid, you clearly are excited about getting this working, and that enthusiasm is wonderful, but each new iteration on this PR is worse and worse. Try `--add-flag` if you want, but keep it simple please.
