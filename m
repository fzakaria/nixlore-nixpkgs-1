From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sdcc: fix build on Darwin
Date: Sun, 04 May 2025 16:51:10 +0000
Message-ID: <403523.c2849310967@nixpkgs.nixlore.dev>
In-Reply-To: <403523@nixpkgs.nixlore.dev>
References: <403523@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403523#issuecomment-2849310967
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Or I can leave it as the current `postPatch` command. Thoughts?

I think postPatch is fine, but personally I'd (1) add a comment saying it can be removed on the next upstream release and (2) make the postPatch fail if applied on the next release, because it's easy to forget / miss a comment.
