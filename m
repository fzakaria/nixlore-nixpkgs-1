From: "kjeremy" <kjeremy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vscode-extensions.ms-vscode-cpptools: 1.20.5 -> 1.21.4
Date: Fri, 26 Jul 2024 15:26:04 +0000
Message-ID: <330165.c2252998284@nixpkgs.nixlore.dev>
In-Reply-To: <330165@nixpkgs.nixlore.dev>
References: <330165@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330165#issuecomment-2252998284
X-GitHub-Login: kjeremy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Hmm I don't have x86 machine to test. Perhaps it's statically linked on aarch64 but not on x86.

That's my guess. We may need to conditionalize the patching based on architecture.
