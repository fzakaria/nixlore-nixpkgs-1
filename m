From: "FireyFly" <FireyFly@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib.strings: deprecate lib.strings.{head,tail}
Date: Tue, 21 May 2024 21:11:29 +0000
Message-ID: <313144.c2123449265@nixpkgs.nixlore.dev>
In-Reply-To: <313144@nixpkgs.nixlore.dev>
References: <313144@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313144#issuecomment-2123449265
X-GitHub-Login: FireyFly
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I updated the PR to warn instead of fully remove the functions, to offer a grace period for people to correct any eventual use of `lib.strings.{head,tail}`
