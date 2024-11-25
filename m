From: "fidgetingbits" <fidgetingbits@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Correct password option docs and add related tests
Date: Mon, 25 Nov 2024 02:04:47 +0000
Message-ID: <310484.c2496525625@nixpkgs.nixlore.dev>
In-Reply-To: <310484@nixpkgs.nixlore.dev>
References: <310484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310484#issuecomment-2496525625
X-GitHub-Login: fidgetingbits
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've purposefully not rebased commits for now to make diffing of feedback a bit easier. I added an additional test to so we can track where `mutableUsers = true` and `mutableUsers = false` differ, which there seems to be one difference for `user.greg` test, which I still need to investigate.
