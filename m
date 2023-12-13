From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `lib.fileset.gitTracked` should support out-of-tree builds
Date: Wed, 13 Dec 2023 17:05:24 +0000
Message-ID: <269283.c1854375562@nixpkgs.nixlore.dev>
In-Reply-To: <269283@nixpkgs.nixlore.dev>
References: <269283@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/269283#issuecomment-1854375562
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ShamrockLee Yeah I think that would be too noisy. Warnings/traces should only be displayed if it's actually something potentially dangerous that the user should know. But in this case, with how the above PR is implemented, it should be reasonably safe to not need that.
