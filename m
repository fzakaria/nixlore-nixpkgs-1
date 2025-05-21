From: "Tillerino" <Tillerino@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mvnd: fix build with graalvm-ce 24
Date: Wed, 21 May 2025 06:37:44 +0000
Message-ID: <407817.c2896771149@nixpkgs.nixlore.dev>
In-Reply-To: <407817@nixpkgs.nixlore.dev>
References: <407817@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407817#issuecomment-2896771149
X-GitHub-Login: Tillerino
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh, I see. Then I guess Oracle isn't an option. Let's see if any of GraalVM people weigh in.

I also saw that `gmavenplus` was removed on master: https://github.com/apache/maven-mvnd/commit/20f8ee0172dc1537343a5be0b5ffdace96c6576e

I'll ask upstream if they would be willing to backport that change to 1.x.

EDIT: nevermind, Groovy was updated on that branch, so 1.0.3 as it is would work for us.
