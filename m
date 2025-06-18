From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] build-support/rust: support multiple git dependencies with the same version
Date: Wed, 18 Jun 2025 16:07:30 +0000
Message-ID: <417900.c2984862226@nixpkgs.nixlore.dev>
In-Reply-To: <417900@nixpkgs.nixlore.dev>
References: <417900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417900#issuecomment-2984862226
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There have been several fix PRs for this.
Here's mine: https://github.com/NixOS/nixpkgs/pull/387337

BTW, have you tested that this works correctly?
By this I mean that the package resolution actually uses both directories, instead of just one of the two.
