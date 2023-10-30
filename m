From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] freetube: fix build, use latest electron
Date: Mon, 30 Oct 2023 05:43:10 +0000
Message-ID: <264084.c1784520197@nixpkgs.nixlore.dev>
In-Reply-To: <264084@nixpkgs.nixlore.dev>
References: <264084@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264084#issuecomment-1784520197
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ryneeverett latest version, catches regression at c236073d10820c7147f89c3dd2dd5de161c79136

the only annoying thing right now, wait_for_text has 15 minutes timeout. To fix that will require PR to nixpkgs test-driver code, for now I think its ok, and its better than adding a sleep in the test.
