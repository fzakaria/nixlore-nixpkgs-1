From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] formats.ini: disable merging as list by default
Date: Thu, 10 Oct 2024 22:32:29 +0000
Message-ID: <346299.r2361531297@nixpkgs.nixlore.dev>
In-Reply-To: <346299@nixpkgs.nixlore.dev>
References: <346299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346299#pullrequestreview-2361531297
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

As the original author of the code, I was doubtful at first, but after thinking about this for a while, I do agree that the original behavior can lead to bugs and it's probably best to change it!

Not a fan of this being a breaking change, but it would be hard to deprecate it softly, so this LGTM.

Perhaps in the future we can deprecate `listsAsDuplicateKeys` entirely and replace it with some explicit way to express which keys support duplicates.

Reviewed-by: infinisil <infinisil@users.noreply.github.com>
