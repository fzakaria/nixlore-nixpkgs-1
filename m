From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: pydantic_2
Date: Sat, 28 Oct 2023 07:12:58 +0000
Message-ID: <263228.c1783729486@nixpkgs.nixlore.dev>
In-Reply-To: <263228@nixpkgs.nixlore.dev>
References: <263228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/263228#issuecomment-1783729486
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

pydantic2 contains breaking changes, and many downstream packages are not yet ready for it.
A variant like pydantic_2 cannot be included in nixpkgs as the following comment.
https://github.com/NixOS/nixpkgs/pull/244564#issuecomment-1644787817
