From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [Nixpkgs meta] Add linting for common anti-patterns in CI
Date: Tue, 10 Jun 2025 23:50:16 +0000
Message-ID: <410468.c2960829357@nixpkgs.nixlore.dev>
In-Reply-To: <410468@nixpkgs.nixlore.dev>
References: <410468@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/410468#issuecomment-2960829357
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think my comment above had the same meaning as the Ratchet check mentality, but thanks for the link.

Sorry i was a bit quick when writing that. I assumed this was yet a issue tracking anti-patterns for reviewers to nit, and not about tracking anti-patterns that tooling can help with.

> Do you mean the "The Ransom Note" section or the "The Death of a Thousand Round Trips" section? And does increasing scope mean fixing nitpicks?

Nitting applies to multiple chapters in that essay, but I had "The Ransom Note" in particular in mind when writing that. "Increasing scope" usually looks like turning a `foo: 1 -> 2` pull request into `foo: 1 -> 2, modernize`.
