From: "gador" <gador@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openjdk: remove references also in CA-derivations
Date: Tue, 26 Nov 2024 15:49:25 +0000
Message-ID: <354451.c2501219045@nixpkgs.nixlore.dev>
In-Reply-To: <354451@nixpkgs.nixlore.dev>
References: <354451@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354451#issuecomment-2501219045
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, this goes a little bit above my understanding, too :-D Thanks for your explanation about the differences and the usecases for  `disallowedReferences` and `removeReferencesTo`
@trofi solution seems to work, so I created #359318
I searched through the PRs and the nixpkgs files, but I haven't found more than those.
