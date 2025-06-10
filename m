From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [Nixpkgs meta] Add linting for common anti-patterns in CI
Date: Tue, 10 Jun 2025 12:47:08 +0000
Message-ID: <410468.c2959070759@nixpkgs.nixlore.dev>
In-Reply-To: <410468@nixpkgs.nixlore.dev>
References: <410468@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/410468#issuecomment-2959070759
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's nice to track these, but _boy howdy_ do we spend a lot of review cycles addressing single instances of these issues one at a time. Please people, consider a [Ratchet check](https://github.com/NixOS/nixpkgs-vet/blob/f55bd45aa3a79e936d21ddc34227007a1b17acca/README.md#ratchet-checks) mentality instead of increasing the scope of otherwise correct PRs and [hold them ransom](https://www.chiark.greenend.org.uk/~sgtatham/quasiblog/code-review-antipatterns/)
