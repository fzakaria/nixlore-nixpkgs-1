From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `lib.fileset.gitTracked` should support out-of-tree builds
Date: Wed, 13 Dec 2023 08:34:56 +0000
Message-ID: <269283.c1853477152@nixpkgs.nixlore.dev>
In-Reply-To: <269283@nixpkgs.nixlore.dev>
References: <269283@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/269283#issuecomment-1853477152
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

How about (also) printing out a message when `.git` directory isn't found? That would be similar to the `No Makefile, do nohhing` but at eval time.

The down side might be repetition of this message whenever one of whenever the expression gets evaluated.
