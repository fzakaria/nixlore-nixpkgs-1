From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Missing Documentation: GitHub Copilot
Date: Tue, 17 Jun 2025 00:49:09 +0000
Message-ID: <417369.c2978582223@nixpkgs.nixlore.dev>
In-Reply-To: <417369@nixpkgs.nixlore.dev>
References: <417369@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/417369#issuecomment-2978582223
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> in the case of new code, such issues are usually pointed out during reviews

You are absolutely right, and #387072 is tackling this issue. We have a CI/linting problem, and improving our current CI systems would help with reviewing, but I truly believe that the way forward is not with large language models, but classic automation.

> I do believe it can be helpful for newcomers in identifying and avoiding such issues.

I admit this may be a bit of a personal preference, but I would hate if a new contributor's first contact with Nixpkgs is an LLM screaming issues at them. I feel like having a human being welcome a new contributor to Nixpkgs is significantly better for retaining these contributors in the long term.

> The intention here isn't to require contributors to use GitHub Copilot, but rather to offer better support for those who might choose to use it.

I understand, but unfortunately Copilot reviews appear for everyone. If someone opts in to use Copilot, they've also opted everyone else in.
