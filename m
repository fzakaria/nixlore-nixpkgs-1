From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] open-webui: 0.6.15 -> 0.6.16
Date: Thu, 17 Jul 2025 19:09:04 +0000
Message-ID: <425382.c3085155877@nixpkgs.nixlore.dev>
In-Reply-To: <425382@nixpkgs.nixlore.dev>
References: <425382@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425382#issuecomment-3085155877
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @drupol no, I assumed it builds → it will work since the change should not be major.

My experience in IT has taught me to never assume anything. This applies even more in `NixOS/nixpkgs`, even more when dealing with Python-based packages, and even *more* when the software in question lives in what I call the "zero space" ([origin](https://orbi.umons.ac.be/handle/20.500.12907/17990)), that is, it's not stable.

> But it sounds like pgvector was still broken.

Precisely. That’s why approving this PR at this point doesn’t seem like a good idea.

> You might want to rebase on a commit from master that includes the pgvector check bypass.

I will, thanks for the suggestion.
