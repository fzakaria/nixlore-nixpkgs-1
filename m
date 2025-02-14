From: "Zimmi48" <Zimmi48@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] auto-multiple-choice: add missing runtime dependencies
Date: Fri, 14 Feb 2025 15:08:21 +0000
Message-ID: <380878.c2659574517@nixpkgs.nixlore.dev>
In-Reply-To: <380878@nixpkgs.nixlore.dev>
References: <380878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380878#issuecomment-2659574517
X-GitHub-Login: Zimmi48
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Also, could you add `graphicsmagick-imagemagick-compat` to the list of dependencies, so we can close #288249 in the same commit?

We can indeed do that and also add the EmailAddress, EmailMIME, EmailSender, EmailSimple perl packages as requested in https://github.com/NixOS/nixpkgs/issues/288249#issuecomment-1938625751.

For `graphicsmagick-imagemagick-compat`, I am not sure how to test that it resolves #288249, so I am not sure whether to just put it in `buildInputs` or also in the `PATH` like I did for the two other tools.
