From: "jbedo" <jbedo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Segfault when loading a package in R on Mac M1
Date: Fri, 18 Oct 2024 21:12:10 +0000
Message-ID: <293777.c2423239898@nixpkgs.nixlore.dev>
In-Reply-To: <293777@nixpkgs.nixlore.dev>
References: <293777@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/293777#issuecomment-2423239898
X-GitHub-Login: jbedo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The tradeoff is between two groups of users, those who manage R dependencies with Nix exclusively and those that do not. The change you're suggesting diverges from upstream behaviour and favours the former group at the expense of the latter. Either way does not prevent users from achieving their goals, but I feel not changing upstream defaults is least surprising and also has lower maintenance cost, particularly with documentation.

This discussion is worthwhile however offtopic for this issue, let's continue in a new one.
