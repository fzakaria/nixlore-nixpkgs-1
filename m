From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] `lib.fileset.gitTracked`: Support out-of-tree builds
Date: Tue, 19 Dec 2023 21:12:39 +0000
Message-ID: <273893.c1863479118@nixpkgs.nixlore.dev>
In-Reply-To: <273893@nixpkgs.nixlore.dev>
References: <273893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273893#issuecomment-1863479118
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ugh CI failed because I forgot to update the tests after updating the `throw` message.

I won't bother waiting another 3h just for CI to finish.. I tested it locally, it works now
