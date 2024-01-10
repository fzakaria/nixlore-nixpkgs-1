From: "dasJ" <dasJ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ci: Check if all nix files are parseable
Date: Wed, 10 Jan 2024 09:19:45 +0000
Message-ID: <279892.c1884467565@nixpkgs.nixlore.dev>
In-Reply-To: <279892@nixpkgs.nixlore.dev>
References: <279892@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279892#issuecomment-1884467565
X-GitHub-Login: dasJ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I agree with that we should **also** verify that the code conforms to RFC-166 once that's merged, but in my opinion this does not replace this workflow.
The goal of this workflow is to verify that the nix reference implementation can correctly parse the files and I don't expect nixfmt to detect cases like https://github.com/NixOS/nixpkgs/pull/279886 since it doesn't care about the validity of symbols.
