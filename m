From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [Nixpkgs meta] Add linting for common anti-patterns in CI
Date: Sat, 24 May 2025 10:45:16 +0000
Message-ID: <410468.c2906766331@nixpkgs.nixlore.dev>
In-Reply-To: <410468@nixpkgs.nixlore.dev>
References: <410468@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/410468#issuecomment-2906766331
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can also add:
- #325892
- #260776
- #253154

`meta.description` also can be checked to:
  - *Be capitalized*
  - *Not start with the definite or an indefinite article*
  - *Not start with the package name*
