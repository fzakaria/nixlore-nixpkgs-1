From: "pyrox0" <pyrox0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: How do we deal with AI-generated issues?
Date: Mon, 03 Nov 2025 15:25:23 +0000
Message-ID: <410741.c3481108128@nixpkgs.nixlore.dev>
In-Reply-To: <410741@nixpkgs.nixlore.dev>
References: <410741@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/410741#issuecomment-3481108128
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

While not specific to issues, something we could consider adopting is https://xeiaso.net/notes/2025/assisted-by-footer/, requiring a commit footer to tag AI assistance in PRs. This way, AI-generated code can be identified more easily. It's not foolproof, of course, but doing these sorts of things automatically is a good idea.

Also: This is not to say that LLM output should be used in nixpkgs, or allowed. I am personally anti-LLM still, and despite trying them in good faith have not found them good for my workflow in any way. I do not believe that LLM-generated code is good for nixpkgs as a whole, but being able to identify it more easily is a good idea.
