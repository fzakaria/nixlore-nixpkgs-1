From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `python3Packages.jaxlib` build failure on x86_64-linux as of `3df29656`
Date: Wed, 13 Dec 2023 15:00:31 +0000
Message-ID: <273676.c1854077869@nixpkgs.nixlore.dev>
In-Reply-To: <273676@nixpkgs.nixlore.dev>
References: <273676@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/273676#issuecomment-1854077869
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Bisected to https://github.com/NixOS/nixpkgs/pull/268425.
