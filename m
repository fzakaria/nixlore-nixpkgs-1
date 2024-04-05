From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv: add meta.repository (fixed)
Date: Fri, 05 Apr 2024 02:46:03 +0000
Message-ID: <300313.c2038690184@nixpkgs.nixlore.dev>
In-Reply-To: <300313@nixpkgs.nixlore.dev>
References: <300313@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300313#issuecomment-2038690184
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @a-n-n-a-l-e-e does this look good to you?

the commit still needs to get squashed. if you're struggling with git one thing i do is create a test branch to experiment on so if i run the wrong git commands i can just toss the branch and start over. eg: `git switch -c test-branch meta.repository` then experiment on `test-branch`.
