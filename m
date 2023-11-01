From: "evanrichter" <evanrichter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] oneVPL for intel gpus
Date: Wed, 01 Nov 2023 16:50:22 +0000
Message-ID: <264621.c1789303773@nixpkgs.nixlore.dev>
In-Reply-To: <264621@nixpkgs.nixlore.dev>
References: <264621@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264621#issuecomment-1789303773
X-GitHub-Login: evanrichter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> My preference would be to have oneVPL dispatch to Media SDK and make the Media SDK derivation private to oneVPL. Intel mentions an unspecified security issue with Media SDK in their deprecation notice, so we could make an option that allows security conscious users to disable Media SDK dispatch.

I think that's a great next step but this PR is "big" enough to me (not in lines changed, just in stepping out of my comfort zone with packages that affect lots of users). I can try a draft of that change after if that's alright
