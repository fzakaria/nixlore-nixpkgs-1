From: "theCapypara" <theCapypara@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] jetbrains: 2025.1.1 -> 2025.1.5
Date: Wed, 16 Jul 2025 21:55:09 +0000
Message-ID: <419026.c3081223831@nixpkgs.nixlore.dev>
In-Reply-To: <419026@nixpkgs.nixlore.dev>
References: <419026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419026#issuecomment-3081223831
X-GitHub-Login: theCapypara
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm a bit confused on what is the actual state of the PR now. Am I understanding correctly that the following PR currently blocks this?:

- https://github.com/NixOS/nixpkgs/pull/425529

Or does this PR contain other alternative changes and we need to settle on which ones to use? As I understand it the changes in this PR cause segfaults with markdown files? And I take it the changes in the above PR don't cause one?

And this PR fixes the src-build but is otherwise not relevant for this PR?:

- https://github.com/NixOS/nixpkgs/pull/425814
