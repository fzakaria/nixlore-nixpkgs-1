From: "misuzu" <misuzu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gotosocial: 0.14.2 -> 0.15.0
Date: Thu, 11 Apr 2024 13:46:38 +0000
Message-ID: <303321.r1994235496@nixpkgs.nixlore.dev>
In-Reply-To: <303321@nixpkgs.nixlore.dev>
References: <303321@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303321#pullrequestreview-1994235496
X-GitHub-Login: misuzu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

`TestValidationTestSuite/TestValidateEmail` is [fixed](https://github.com/superseriousbusiness/gotosocial/pull/2760) now (thank you, @blakesmith!), we should remove it from `skippedTests`
